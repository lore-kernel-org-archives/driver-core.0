Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525337;
	b=dUqjnW9aYrymQdkWa3uqBEAMRLXEIr57gBd7MltpRLMufaNPQgXIeKBe8hcYMHCRf1DP
	 /nGCFvJ2FXcr5KPm1os7+d5esdwEWukGXi9a7E+t6MtmLY1dc8D4qus99kc2Qyocbu5Wh
	 3ubJuQNMTYJmfVmpCkwA34LHbyDeTxteMqAm+i2QFD4YECe51xH2bfsS3+gXoBJJGaCKa
	 BPVbanlPfSS6ZttYcbSvxa5zO1PHWzV8eptspgs9TP2UoRZ2dhR4oTWQE/eYX2yWndWB6
	 uAqPO/AVmmob7adtZ8sHIGLTyRPawDhUJEpQLohNZyeT151U2qmd++iTCAHwNC+Wjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
	b=2vZqmk630VTpSXI8deOIlP4/qRwMvfuuw6HLh70CkmVA0bz7ycmnO2OxmRSz5/59ROlT
	 wJpStAaWWyknHHWxg9R4LYTDyZ0Tn8JhGz3CBChIJhn5aOWAkm20uxCTBvZp9RGhtekXL
	 D3fh0ahi8F887wsVqH8p8v2ws1ZOIuFpvrlleX5keQS4jhzi2uqEbm5RTK+PitfhPwC9g
	 fPSXnYW+9dbUZ385x/mGnE1+z/gDCcmZnIxnPoZegSJMLHOD9WqGepJCdLW/Br33dsHRJ
	 cMQYVV1J7j0pwWJ7QbGG0yhmXrp+ZpoDQseefg8c+fEweLyVRvGSwbFbmpDQmvdxxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMK1PkE4;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AB1606A321
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 02:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AB1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMK1PkE4
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde827b7b95so955563a12.0
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 18:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525336; x=1797130136; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=rMK1PkE4INXPFyEkCIB2A4qgj4K6Vi6GF0PQ88VuOSwAA4qRsXuPcOFMR3Yn6bxshN
         6rmI0P3Nhwn1JwBOwQUovffV/HqDwJ4EpC5KTzorBk1QiZBmTmQ1E9LDi6FtCWdGoBJW
         qCTUYoQyh81njlc1cozwrhcA243a5HEZzrxSB1RdQ1DQ9ZvTgNfXJA90fQdCRna9rFfM
         kXprhaTJwRnhGQslevT6Q9wV9XsFVlWpwJFGTDFEG/QweXBO4rG6yh1r+zQ0eLzfwUtt
         UEVFMQgVLEl22HUeQ1aGDPEZg4jQRZS0a60YCUADE6wKY0sZAkaYEQtqJtGnozyF926C
         a76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525336; x=1797130136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzRKsZicAVzVKHgry07Mr2HY0JzKVTiA3sjG4CENq10=;
        b=0cPwycHX5n4ch50i95hCiFCER6LcUfwJlEOU+LaSGn93bfbUqExHAiqMtlM5Bub2Qa
         0cU6rKX5Opf9z8j76qJKhYBU/3PqIWeuuPgd3prW3KXaUzgCgSTEukc3g8GORdr+SrAl
         yRW2Yq5IOEVLh0FTr+21+GPbiyDXudvqE0wF6G3Bj5/wrC8fYLQHe9+i2FyAc4k/ifGN
         XlfxQwLXKgYTrkj9I63BweCmtbisSqVgFo5QU4fEbz7adrveS2fiwSUEakCUMoDxvhGp
         VeV/+Edsx7N8kjRSBt7ieGx4tKb5FYV9okPmMOkX8vkDJCVNWORAkcvAlYE9Ji7pAsUT
         Mm/Q==
X-Forwarded-Encrypted: i=1; AL+hErFi2LCtS9N3Lu65iTICg2nZS9S3l1QIZCddMS3FMqOMgPKQA9/ifsyuimABcLONqVgAuftbXZgkEIetOA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+hMsEfaodlTR4sW1XPFDMExuZ3FkC6XdHxRXDVqH/2Ag1cxZ9/
	TaDdMTHLRrQMeri7GH3AsPAlRxtnWVTLNNp6S8vhGu+AJUlvMebFnSU9
X-Gm-Gg: AZFdTZdC3RZ9zo8g3hiGYPCN9UTLzVXlqOOjSsXIWZAqG8r51Zap1N/2F5MewU/zoH/
	DxFyA5LHAgsMo87lvKNvY6jAYH2FtjAcNs1/CdKQTFuXUFdVzmbfi3cRIXNTpRFH3hVgKFj3LCU
	oC5QO7dQp3coz3FFQfe+7nvUVASwsD+jnC+mFLTzDnpjubThfWRAw2oWQs9L0249n1WapGANkpx
	2itgqY1L8u1jWYzwA/Uon5PJCl+pH0B/lcfnbK6hLJdDAX8dUFi1m/H4Q8MTQniR/VQbq2UR0aj
	Xo/swKubuvSqZ62B3GvaC6e3Pz9uU4AV9smDONp8+IaV8eqGwYMWy613VmYqbGjRWcxIxkCD95Q
	1syorV1clvLB4wAWcFAHHMfFPj24FEKKVFUxPd8J/i7PT1ebi3K35wiTTVWUfwqaFT1QYGQ0vtS
	5n3tDtS3Mb+/WvfBR2zkK+002Y29+ldtLgflaK1LtZZ4wD8FvMtJlcSTJ7DknGFwUh/1Gd27hk5
	9OwzwhambHeC+gHOb2Vxj9lH98dNK121vmLDWOLtJz9a6JV7BHK2xTgOc355ULZMdUa5R6L7PcI
	FUe/LzXlyYgXDNLBJNCgiqjrCzFPm7zE4NPAC0XxIrMHw3y8UKGWwEcxCuBhfnAaYMSACgmjIf7
	+ZA==
X-Received: by 2002:a05:6a21:7018:b0:3de:b95:d50f with SMTP id adf61e73a8af0-41561939178mr6171889637.24.1796525336522;
        Sat, 05 Dec 2026 18:48:56 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: codecs: wcd938x: deselect mux on probe failures
Date: Sun,  6 Dec 2026 10:48:33 +0800
Message-ID: <20261206024833.37825-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

wcd938x_populate_dt_data() selects the optional us/euro mux and records
mux_setup_done. If a later probe step fails, wcd938x_probe() returns
without deselecting the mux.

Route probe failures through a common mux cleanup helper once the private
data is available. Use the same helper for jack reconfiguration and driver
remove so mux_setup_done stays consistent in all deselect paths.

Fixes: eec611d26f84 ("ASoC: codecs: wcd938x: add mux control support for hp audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..0ceec20d26 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3167,6 +3167,14 @@ static const struct snd_soc_component_driver soc_codec_dev_wcd938x = {
 	.endianness = 1,
 };
 
+static void wcd938x_mux_deselect(struct wcd938x_priv *wcd938x)
+{
+	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done) {
+		mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x->mux_setup_done = false;
+	}
+}
+
 static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 {
 	struct wcd938x_priv *wcd938x = snd_soc_component_get_drvdata(component);
@@ -3174,8 +3182,7 @@ static bool wcd938x_swap_gnd_mic(struct snd_soc_component *component)
 	int ret;
 
 	if (wcd938x->us_euro_mux) {
-		if (wcd938x->mux_setup_done)
-			mux_control_deselect(wcd938x->us_euro_mux);
+		wcd938x_mux_deselect(wcd938x);
 
 		ret = mux_control_try_select(wcd938x->us_euro_mux, !wcd938x->mux_state);
 		if (ret) {
@@ -3487,17 +3494,17 @@ static int wcd938x_probe(struct platform_device *pdev)
 
 	ret = wcd938x_populate_dt_data(wcd938x, dev);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	ret = wcd938x_add_slave_components(wcd938x, dev, &match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	wcd938x_reset(wcd938x);
 
 	ret = component_master_add_with_match(dev, &wcd938x_comp_ops, match);
 	if (ret)
-		return ret;
+		goto err_mux_deselect;
 
 	pm_runtime_set_autosuspend_delay(dev, 1000);
 	pm_runtime_use_autosuspend(dev);
@@ -3507,6 +3514,10 @@ static int wcd938x_probe(struct platform_device *pdev)
 	pm_runtime_idle(dev);
 
 	return 0;
+
+err_mux_deselect:
+	wcd938x_mux_deselect(wcd938x);
+	return ret;
 }
 
 static void wcd938x_remove(struct platform_device *pdev)
@@ -3520,8 +3531,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 	pm_runtime_set_suspended(dev);
 	pm_runtime_dont_use_autosuspend(dev);
 
-	if (wcd938x->us_euro_mux && wcd938x->mux_setup_done)
-		mux_control_deselect(wcd938x->us_euro_mux);
+	wcd938x_mux_deselect(wcd938x);
 }
 
 #if defined(CONFIG_OF)
-- 
2.54.0 (Apple Git-157)

