Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608239;
	b=PifkYtRNA35LNVDZHxmZl3GegUZWWmzW+WyXu4urdyN8W/7oHa690WPeV7yamFoOwqS9
	 skCyn2DbFW3ZRFTqo6K1jATuaXM3Ul5+TZYXV7zv+am1o/MAQCbn2Ipb8y6Tz+BS/q4SK
	 j9XrwKyt+QVxFOjkfWVQiEBH1Zksd1avZOYspghwLzyP0PC12/TwNVXXiXC2VvQh3jCZH
	 HCYjBAjnzcPtgVQn+YAa1eGdy1GOobB7/JYXf7ow5p9/rM8oEwlcEr6gQqE4sitXjkg4Z
	 giEPpcwcUnBz/Rl2GlB+wE0rr8iCojPj248G/BhWadTjeaQZts8KJcy4XW3scY6LtWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608239;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=J10/cGOsH1npjwdyAcdwhrbC0mWBIUMaFwFKscbz1gquoJU+DkHaO2JdgAdGCGrBtaiU
	 rPQWBvqFv00HLORtbkM5Gn3Wa23Sy+JSAcuvvZXKA2Yn4m+TkXb3VLAIpUmj0iSAcxa9j
	 BEFY84n4ietIz1JPNWmeDz/R/XUO81gHDv3BrsY1/Ez/DRjjs1uVmIglXta+aaA6/bYa+
	 CWDZkPI0tfp60oeMMY7ERxqgGA+J5d9wCOqw/Ma3r3aS4TTd5vkt+HYkco8ASkta4kQb9
	 1HwHWYQea/ka0murwYdhXWq5UadO+OfuzimVwDuu13K67E2Q1FbiF4ByvbkbD5jDJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FF3606A33C
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38FF3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608237;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=J01QOA5bxfWNf8yAQe0vpSO565mppfsmSK5M5euf/PPNLZQONdAq36JZIdlYzvog4+fsnG
	YZ1hWkvN1DHskWfOEHYGKVHo+cMnQKwr8/O8vRzguu35S9G/VgcfGE9/V05fF+yrn3z5//
	UW5wldtMXm8zZidLuhkH3HJgIPf8oEQ=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-fik7XGAnNb-OLHndqXOz5Q-1; Mon, 7 Dec 2026 01:50:35 +0000
X-MC-Unique: fik7XGAnNb-OLHndqXOz5Q-1
X-Mimecast-MFC-AGG-ID: fik7XGAnNb-OLHndqXOz5Q_1796608235
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so500117585a.3
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608235; x=1797213035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=w4Lzt5RfWYSZMRk4hjIP29hAf/hR87c8f+GBv3AndHL+LyjQBzN5BRsQ68SfAsKF+y
         9uh9Aut7QMkHfB01DVUP6j/b5tz9XasiLnJfNajTmgCwRMmR9pjq13cNSmeKWsj5gQIV
         cDs+Si6HABvaIGLx6B0DzPsadzXCDB6lpkRQGWl+B9qKctC4s2BB/rLOQYIdfUNqFpKq
         rZWRaE/4dZjNAZnLIZY0A/wbjoILG3oexeophDmXMY8OtK968Wf3dPp8MYsNBbXHrbQi
         2FhEjMVYc3oqSwjC/Fes43Jq3J49slXY3krUkCncX77VZS6AgT8Y5ymUQZdq/3DLRjHe
         k7gg==
X-Forwarded-Encrypted: i=1; AL+hErFpVLL55CR5qAEMA3oeNptLZCys4ShgiYRtwd9EpHw7J1un/0hfpCg3/WbRJRdJPPBD+3h2XuvaaMEpOw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+RCFKeACCSEj+tZOCVCwqpNjpppAGzPwBxQnnky92JjK9Qjt94
	7MFv4iOCZQX1FvZ5pqlta7YSVBCow3giD6LjAK3lw5/rFsRVq0SCSQMZ2koGjJiWBt4d/cSeISc
	WwJHjYos/0+HgwtBPMUr4npzY6TUgca6ijgZ6XSsT+NlpbPbKt+zHw/76qBbD+bMS
X-Gm-Gg: AZFdTZeBsXXaQkEfoqB5Sejz5VL/RGXOXJcSnvjkzA4Z8BzyA+ev0p/cW+DKjUdVr5i
	XRX0O2A9KWC/rmkQCrUFOrSbvXUl4SO+/E/xjIZtT+XFU4nL5I8eeAfBZob2/jN2DgLLsOmyeQR
	XcuehpDIQ5pIatRM6hizG6roTXoKbSxpnMwUcT3gwcSu4PIlUeNFr6Zj+RULOYkOxyJJty3Dt0u
	A08jg/+414VrTpuz9vNC9xPmJaDfpVi8rKxrZaE9LDT09FpzxeukY+X7C+B5ucx3s9/pb6VTFsd
	t775x6pTTiwS+94M1Qa3gXG5ErJ4MqWwPCJ4DMYBJ7ogSSx2EQg2jOIKpf4LYTfeHGbn94knwjp
	jWgcCuFTROZJE/8fBK6RC5BHpqWMHlce18eHXzfiq8hBnLVw96YJ12njDwLwNqRhWHfj0Rhd5uB
	Wq72NCKQHYTZQ52mTkL/IU/BR0QeAZRPBKXAN8x4wOP1ExKEgFlyTqLXMX
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341791185a.20.1796608234964;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341789785a.20.1796608234551;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:35 -0500
Subject: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=yXFPrBxlJSwK9J2J3LHM/kbV9arY64DEMfHMDPTU/N8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK4oJR5PuX1EnO2TccBNpd2THu+9IvbUlT/s2qzMx
 0sm9s3Z21HKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBEzM8zMsz+kfBh7cXDZjbz
 8mZO9599psbmVvUF+9yEmLVTnE/1MEQy/NNynqbH6N43Jadi49lDm00Kc35OW+KbqMhZccb9w9O
 da7gB
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gEja5UTdQYmf4CbO2vhH4u3jz6WgfyyuYu1EUsVxh34_1796608235
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, export
genpd_sync_state().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c   | 3 ++-
 include/linux/pm_domain.h | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..fb40827895df 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm_domain *genpd)
 	return ret;
 }
 
-static void genpd_sync_state(struct device *dev)
+void genpd_sync_state(struct device *dev)
 {
 	return of_genpd_sync_state(dev->of_node);
 }
+EXPORT_SYMBOL_GPL(genpd_sync_state);
 
 /**
  * of_genpd_add_provider_simple() - Register a simple PM domain provider
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 14e0e346c610..709f53bd63e3 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -340,6 +340,7 @@ int dev_pm_genpd_set_hwmode(struct device *dev, bool enable);
 bool dev_pm_genpd_get_hwmode(struct device *dev);
 int dev_pm_genpd_rpm_always_on(struct device *dev, bool on);
 bool dev_pm_genpd_is_on(struct device *dev);
+void genpd_sync_state(struct device *dev);
 
 extern struct dev_power_governor simple_qos_governor;
 extern struct dev_power_governor pm_domain_always_on_gov;
@@ -437,6 +438,8 @@ static inline bool dev_pm_genpd_is_on(struct device *dev)
 	return false;
 }
 
+static inline void genpd_sync_state(struct device *dev) {}
+
 #define simple_qos_governor		(*(struct dev_power_governor *)(NULL))
 #define pm_domain_always_on_gov		(*(struct dev_power_governor *)(NULL))
 #endif

-- 
2.56.1

