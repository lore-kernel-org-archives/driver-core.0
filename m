Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608232;
	b=Em0r9dkev4VqRxvOmePYs7Sm9lLK/z517RF8wKZoRmVSNsy9yT/69LYkfm2xS9oBb8j7
	 J39zgIMMca5pgflm3w7hWu+GlOI6FL19j3QXmiF/YSy3B8xTcTcPuvT/r+lW4LrokilAM
	 LpTRFG5Aac1/UaecjGLk34Xd1P2SiqrQle8SyE0evd6dnlNMpMv3AxrKzEpYpm0YXVXSQ
	 Slxeb3mkat1Sql3aI1pll7hJEoI2D1kRPlZemtvclWkXeiyXMX3+7rxtHSkQZD/9Q3BGe
	 ZSkTLwBPKt/LabGrUxqsDSrjqWf/E1WO57AfBh1DwOi3QIXA59ln4IHWLZagCGrAjxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608232;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
	b=fyfor8NiJPYY9aalt4XMrd244A/0FJsLVQqQMLKQUXx9UTGNq9rTxMYVyGOtEhOavT/+
	 js5FwZ+RzhiuFIVudhDIoAAzP8MFfsRPTnbxSFbLMAmTK83EMyPVghENVdnct9aMmoi1l
	 7bmsAyJxctj61Um3rggNZglpBrOfKiP3vMsBuBFIO68RIdVcgtZZKZ/eIwdLOpTuVieWL
	 PotztiCSnTTVU2vV60fgpOowj+eJWKohld3Wtk+hyb0iLT/AUo7zVOrCxOLLiBBUHlWpV
	 jrsnBLjvICJJF7OrrWKWhHdL8/kWxjll3y5bS1r6UaRteVI8M7hzYaIr2Zs0p7qJD1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XlkbF9wO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF63E606A321
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF63E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XlkbF9wO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608230;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
	b=XlkbF9wOT8/ECrgAk++EC+2gXut5cu9r+XRrxTpKHCJWgkio0GgLNx2ezBZ3RFuuIDmwSX
	9Pt5PnrpKSodBB5HcceDgjt8haq+urSMPjQfd9adHEhj5o3DP9eU/8ifKWZ1QNcnPSciG6
	O8HmvAaDOQfRUiEnrv1RDM19fk2ULNU=
X-MC-Rep: binary re single
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-28PyvED6O32FpIKhOusNLQ-1; Mon, 7 Dec 2026 01:50:29 +0000
X-MC-Unique: 28PyvED6O32FpIKhOusNLQ-1
X-Mimecast-MFC-AGG-ID: 28PyvED6O32FpIKhOusNLQ_1796608228
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55df0f1283dso47862451cf.0
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608228; x=1797213028;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
        b=aNMvAsbUf2S7adbzmcDnRYs5H2sORkF27pmubrWcNKu9LnecL57cKyq4E+QDivRoBu
         IZhqWYX55GPaEzn+XSZQjR30Mj0s4xhQUCvsvMJsT1pr0wKRNzMVrU2Uom2kw+6/VHMd
         3wuZ8y0UKvDq26s/vqyS4lKjS+iLN3RssI9PTHxML3LQ6nhYDm78+r9za4iZnWfHDRd2
         JrIYyTDNEtUOZozU39PBftp10fdO/4mK6ae6Jp5Mt34PlKALVauwQjiiKekxXBOGpfri
         pcb9V1F3YOrENx+cstxZDAWEYWHnVhdANBkoJn8vDx74fxCA8jqMjKbA0mkkHuz976sV
         aJcg==
X-Forwarded-Encrypted: i=1; AL+hErFfzosLgOKlZxNW6kmf3NI4Y63FYIHtK8le8p5q0xHpG5vNehsROQnQ+B8qKV0ayR4+PDXt94Q6CkP9Og==@lists.linux.dev
X-Gm-Message-State: APuU4Z/sSIyXmeBcTg24iAy8uigd4V+7r3So+MbfiEFDBdOobD7qd84K
	Qm9v5IdfPOZYL3HPFEvR50r+MO5TZ/5EhTzp1a7hSIBrkx/jWmW066iZ8Ewj2wnch+MULMI8GuF
	KKXDrljyRGK6Zf9pwTbaVmof1rUi9KTX5HcBbtuAVFxNspq5/O4SVOetWrFG5lpUb
X-Gm-Gg: AZFdTZei0tt6hfxVE5ocy9XHbKerNoCvNipiX5uTBwdC9tg9HhqbtUofLu6907MpdJu
	p2xc2vW5bUm43glCu57sayOfAIYivudK6CkJJtYFE15B3SkIQjDaPyhrZSe6Kyhsp3Fl6uethlK
	1h3d+yLgCa8tOU65RroG8nYuEwo2akE0x0tO06SNJKf1QutH/KFHhO25s7ORtvrjaiInAN9WLyk
	xm2Jy1WjtbKhjjBNVA2KA9xJ5Odun85NqEvLdVLMMiPLlSgXjKAX0YaJl9sM/skdYiWhJDAhW77
	f5gy0T2V0nuVGtiEskaaaaJL+U0C4fIx0I7EqIe9SPrGasnF7KZ5tUz1nRqOI7kDjRsvaH8Plyl
	Gj37ITG/n7Dz1ZgDh2xq0nwsPvnBTYaUqtNhMBIbo5nozUDYowFUxH24DRW0W/+r06ubzHkrf2E
	CXgv08wr1cpj2QMBxVZ+juGAKuT/rMoFJRPQ5iZrwHrOWQNHnon/7uU/cx
X-Received: by 2002:a05:620a:4492:b0:93f:3e39:efa1 with SMTP id af79cd13be357-94a827e2bc4mr1482465585a.23.1796608228353;
        Sun, 06 Dec 2026 17:50:28 -0800 (PST)
X-Received: by 2002:a05:620a:4492:b0:93f:3e39:efa1 with SMTP id af79cd13be357-94a827e2bc4mr1482463185a.23.1796608227772;
        Sun, 06 Dec 2026 17:50:27 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:26 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v4 0/9] driver: core: add a shared sync_state helper for
 clocks, interconnects, power domains
Date: Sun, 06 Dec 2026 20:49:33 -0500
Message-Id: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLQbEqxgWtfzCiKmmU4iGc
 HcrLr/FeyspokDpXKwUsYjKM2QcDwX50YUBLH022dLWxpaG/WNi/QTPmlwCn1zfVGjRVMZSjl4
 RN3nvw0v3t87XO3z6XWjbvmlqudtyAAAA
X-Change-ID: 20261201-clk-sync-state-8ad73e9e7312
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
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=5083; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=GylXVyfTu0AhZqOGeiRIBnaGGFCwKf4dhk0u5HjSrWk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBM7LdYorm5uuYnaWXjnJIawiRly3Ura30aN96fKP7
 Rv7Aio6SlkYxLgYZMUUWZbkGhVEpK6yvXdHkwVmDisTyBAGLk4BmMgKcUaGY9/9ip+qXpl+p8r7
 rW7K6vrH6U57I6anKWvrP/Rc2JS8jOGfPvOVK8+m/5VLNOidMu15tf881wSNpVOFF37PNt6v4nW
 dAQA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: deEkyc8V6SFi5RN7SQ80II5sBznZUGnofk0IPVcNCD8_1796608228
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Merge strategy:
- My suggestion is for subsystems to leave an Acked-by, and merge all of
  this through the driver core.

Changes since v3:
- Drop the list in the driver core; move to a shared helper based on the
  LPC discussions.
- Export genpd_sync_state()
- Allow icc_sync_state() to be called for any device
- Have interconnect framework set icc_sync_state() for all providers
- Link to v3: https://lore.kernel.org/all/20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com/

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Brian Masney (9):
      clk: implement sync_state support
      pmdomain: core: export genpd_sync_state()
      interconnect: allow sync_state to be called for any device
      driver: core: add dev_shared_sync_state()
      clk: set sync_state callback for all clk providers
      clk: qcom: remove icc_sync_state() callbacks
      pmdomain: core: use dev_shared_sync_state instead of genpd_sync_state
      interconnect: configure all providers to use dev_shared_sync_state()
      interconnect: remove icc_sync_state() callback from all drivers

 drivers/base/core.c                    |  30 ++++++++
 drivers/clk/clk.c                      | 132 +++++++++++++++++++++++++++++----
 drivers/clk/qcom/apss-ipq5424.c        |   1 -
 drivers/clk/qcom/clk-cbf-8996.c        |   3 -
 drivers/clk/qcom/gcc-ipq5332.c         |   1 -
 drivers/clk/qcom/gcc-ipq5424.c         |   1 -
 drivers/clk/qcom/gcc-ipq9574.c         |   1 -
 drivers/clk/qcom/gcc-ipq9650.c         |   1 -
 drivers/clk/qcom/nsscc-ipq5424.c       |   1 -
 drivers/clk/qcom/nsscc-ipq9574.c       |   1 -
 drivers/interconnect/core.c            |  32 ++++++--
 drivers/interconnect/imx/imx8mq.c      |   1 -
 drivers/interconnect/mediatek/mt8183.c |   1 -
 drivers/interconnect/mediatek/mt8195.c |   1 -
 drivers/interconnect/mediatek/mt8196.c |   1 -
 drivers/interconnect/qcom/eliza.c      |   1 -
 drivers/interconnect/qcom/glymur.c     |   1 -
 drivers/interconnect/qcom/hawi.c       |   1 -
 drivers/interconnect/qcom/kaanapali.c  |   1 -
 drivers/interconnect/qcom/kuno.c       |   1 -
 drivers/interconnect/qcom/maili.c      |   1 -
 drivers/interconnect/qcom/milos.c      |   1 -
 drivers/interconnect/qcom/msm8909.c    |   1 -
 drivers/interconnect/qcom/msm8937.c    |   1 -
 drivers/interconnect/qcom/msm8939.c    |   1 -
 drivers/interconnect/qcom/msm8974.c    |   1 -
 drivers/interconnect/qcom/msm8976.c    |   1 -
 drivers/interconnect/qcom/msm8996.c    |   1 -
 drivers/interconnect/qcom/nord.c       |   1 -
 drivers/interconnect/qcom/osm-l3.c     |   1 -
 drivers/interconnect/qcom/qcm2290.c    |   1 -
 drivers/interconnect/qcom/qcs615.c     |   1 -
 drivers/interconnect/qcom/qcs8300.c    |   1 -
 drivers/interconnect/qcom/sa8775p.c    |   1 -
 drivers/interconnect/qcom/sar2130p.c   |   1 -
 drivers/interconnect/qcom/sc7180.c     |   1 -
 drivers/interconnect/qcom/sc7280.c     |   1 -
 drivers/interconnect/qcom/sc8180x.c    |   1 -
 drivers/interconnect/qcom/sc8280xp.c   |   1 -
 drivers/interconnect/qcom/sdm670.c     |   1 -
 drivers/interconnect/qcom/sdm845.c     |   1 -
 drivers/interconnect/qcom/sdx55.c      |   1 -
 drivers/interconnect/qcom/sdx65.c      |   1 -
 drivers/interconnect/qcom/sdx75.c      |   1 -
 drivers/interconnect/qcom/shikra.c     |   1 -
 drivers/interconnect/qcom/sm6115.c     |   1 -
 drivers/interconnect/qcom/sm6350.c     |   1 -
 drivers/interconnect/qcom/sm7150.c     |   1 -
 drivers/interconnect/qcom/sm8250.c     |   1 -
 drivers/interconnect/qcom/sm8350.c     |   1 -
 drivers/interconnect/qcom/sm8450.c     |   1 -
 drivers/interconnect/qcom/sm8550.c     |   1 -
 drivers/interconnect/qcom/sm8650.c     |   1 -
 drivers/interconnect/qcom/sm8750.c     |   1 -
 drivers/interconnect/qcom/x1e80100.c   |   1 -
 drivers/interconnect/samsung/exynos.c  |   1 -
 drivers/pmdomain/core.c                |   7 +-
 include/linux/clk.h                    |  14 ++++
 include/linux/device.h                 |   2 +
 include/linux/pm_domain.h              |   3 +
 60 files changed, 199 insertions(+), 76 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git riscv-dt-fixes
change-id: 20261201-clk-sync-state-8ad73e9e7312

Best regards,
--  
Brian Masney <bmasney@redhat.com>

