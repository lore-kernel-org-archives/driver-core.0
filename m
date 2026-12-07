Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608246;
	b=UHi7FNu7jgDjYvRoUWA1IX87qb4kXu7BWA3UfawavE8rZVH5nZqDcKg5YNaTzvoPz9rI
	 aiFlWYEH3ySfu2J/A92sxXUh41v0AygstztIKds5330DJdcj8MwKCf0E5wWaVjUIDrIYu
	 lqsLQX6lBEIjiyTd+HRFsP5vHoahg0zfDmjKKzueVd6W2uAFdNmk9Wkpg3HLafUBC22lT
	 DqqU0xS1KZt1dyBpNzsBJkVcV/CKwDTSAGY/yTEezqIblItaO/d+x98UBEIEoEPhMZPS7
	 gKnWEyPwNpt+l/irw+qCHkbVpwnLxYVE/HIVPkhah/prdU+Bkp0kU5FZpj/ZlH6zkqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608246;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=RGJn9qpiSjlf3+KWhPrhBK7IXCnlAwMfdf6x3D0Yfdv63GgSSXcjfYbVP5n+82/SeQ8F
	 gXncqyDVKuYpADcGaG9DD0qIzDoyeGGgbj/YGi/bCtvi8h7ung9oV4defy1vvXJBQj1Fj
	 Tvb/ktE4PzGQT+Ia+7riKSAOPPYelq+5Ylt4wTKgOVbbbaPuIFFkqKM97+t26UoWdzUiH
	 KQNlNh3g5afrmEeyVTP/tvKwq2mDxgy1XYWgrYw5nk1WvpZA+D+xy85awcW6XMq3BSfX3
	 J7PX+tRfpIubD1hRgKrFK94GhPOGUvjwQV4VdOUlsYOMinvHK0OTAGkuWwMuLe96p3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R07tJlBH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8E3606A33B
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8E3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R07tJlBH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608245;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=R07tJlBHjF1sTzupyND+jp0/iVTJD5Z05EQg9o6qmzpdFT3O1dWEqpEyKSCUtbFmdzm9tJ
	0RrJdrg79aY13lVHmsr+AgDVR2LVUsF/uuGNDb9lFIkrR2LvdfHGC+IqyYsjljD8RReApz
	T+gZdiS9RQpNg3f+AB3hFbeXJ8K7T5Q=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-377-Pvy7_errNJKMh0YlKfmVbA-1; Mon, 7 Dec 2026 01:50:39 +0000
X-MC-Unique: Pvy7_errNJKMh0YlKfmVbA-1
X-Mimecast-MFC-AGG-ID: Pvy7_errNJKMh0YlKfmVbA_1796608239
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so668991685a.2
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608239; x=1797213039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=PJhByXVQmoh5b4v2lzUjKFK++uy7Gp4utp888Mm6jniSBEXRtOV6MUEeQefj4mE31A
         uxqZDXhtAHifgQhA1nrIhI/7BhbspK0JAeGVd7OASxjl4ZM7iNxDVVIhpqVdxdaAiQ55
         ihZxxD7833sjkY53O4fbZ7iEdLD5vbDvU0/K1a803WiX/Nybs1I8xqF2CzyPGSnB5R+V
         GEQ2NT0Vb8qguCt9UayustIciGAlZFJHHuIo9uwpVsKYGFOwtMsZZP/8j2IaeWlm5AN+
         UNGbMe2TOMDbmkY2/ZqsFMDjYK+auUPV6rVfilLaVMqglSyLlxeRoaa0I5CGsgQFz1fW
         im7g==
X-Forwarded-Encrypted: i=1; AL+hErHRq89Zjud7TrYOLkJ47cqE0seoYKW2AZUWQSsAXkXvjLFYxiwngKp3Q8U95Id4Xyz41lDszzYKhwyN2A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MwlfqAnYyuKRHFqfAxHAmah8xQVLRrDGqax4NbvXluODNeuKN
	YjnhnQEHgaoke1L00YgagW77p1d8DUUGm/319oNjQNqWpECaoiezOHYritEfLAQfu86iTQWpuDW
	2mgVekiFRYJesLHkGxj+EGXUi4esmwPTUsulbxnY4iyZiYKit4UnIdWTyJGBQTzFn
X-Gm-Gg: AZFdTZe2fF4a5A7q77JjMmtZk6zXZKGG4+fkKsq1912+oCFxaKdqeA9jUPFIl/LT0He
	9/PjDYGcjifrlYXhNQeGOB13j+owzz8S0gp3yJfMlirNbjRBEP0JaUkmoa2/PcJwtDE1Dy0GPE9
	fZWecZxlD/gY7cK40o85Q9IX6PfQK0+YMjfZeKgh8BDFEZrbaRMhYppDl+smsmux3A3CHPNJGVo
	bPdU4mfcnPy13/TlKD5kWAwAwMjazVnnqq8K00Ag6XfOTkNTRHpdJpckyapBMHY8rwkJ+CfLEMZ
	4utiEn6q2NhldjIJT1r8vVBHig06qJnvbsJ+cv/bWUmAz1NMR8pN58WxASDtTMg6BKADg+v6a1F
	S0qOh8z780i4MrbHaww/1xc30f1YLEys6bKB2+aFM17AldtAn5YVds1iu/YAinNync4qj0MX4Tc
	B5agSE2qU2X34qFOJdp+4+oN9au4JiVVHN1sRSgH7EmdqFDlfs2GTzwlya
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411793285a.71.1796608238598;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411789785a.71.1796608238046;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:37 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:36 -0500
Subject: [PATCH v4 3/9] interconnect: allow sync_state to be called for any
 device
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=ssxml4z9AFw9OW1Xb24UdjP0MBOdP1Zmnnk6jU2+2rE=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5OCl1y+Nz+c1tviq8/EB6olMQp+fuL+MJXEmuXz
 +mOXyW1tqOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJpC5gZPhYvHBuLK+tNN8f
 rod/2q5dXnj3/+wWl6YFiVqpfx1WTfBmZOjmKOMVKY1kWSCSdOzE7r2bZqa+kzT1WbgrZH7XhgV
 OJYwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wVBEtgvmgmFdfs2Udy1WHDEnypRxWz3aPoHZl2Som3A_1796608239
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, let's update
icc_sync_state() so that it can be called for devices that are not
interconnect providers. In that case, icc_sync_state() will return
early.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..88b9f5552587 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
 	struct icc_node *n;
 	static int count;
 
-	count++;
-
-	if (count < providers_count)
-		return;
-
 	mutex_lock(&icc_lock);
+
+	/*
+	 * icc_sync_state() may be called for any device, including ones that
+	 * are not interconnect providers. This happens when a device provides
+	 * several kinds of resources (clocks, power domains, interconnects,
+	 * ...) and a shared sync_state callback is used for all of them. Only
+	 * count devices that are actually registered interconnect providers,
+	 * otherwise unrelated devices would bump the counter and flip the
+	 * interconnect framework into its synced state too early.
+	 */
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->dev == dev)
+			goto found;
+
+	mutex_unlock(&icc_lock);
+	return;
+
+found:
+	if (++count < providers_count) {
+		mutex_unlock(&icc_lock);
+		return;
+	}
+
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {

-- 
2.56.1

