Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859869;
	b=Easi10ms9f6oMRX8uP0cRQJ3OeeOh+45I+4h5Ch91Jy5L6CcYZOITQlNwnp6t9mB7Orp
	 XxJ12Qy8GEgtspkj9JkrS5LVKbVCb5Zc2cqVdX+astQoj3oM+i8M+aqFwOD8TBIj9Sv8Y
	 rBMf83t+fxfBKjpmX0XPG6ej7bwU4VwOwSseoP6hvoGvpp6N5unI+jbPvH1KgfSV0IDjN
	 oGKbN0y5OhhhUsBpQ7usJWoQvO1UJPplXFtK2pWVU8KlJS7JsMqbP650leHPEeaDZmpsO
	 jz0AkD/aP7aOewpby47zmBjdRqD52s2PWWkk+suJry/QlzUw+Z4a9YAbVLiexUGKD4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859869;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=SDOX4p3j/6ghWG0Gd3IB8pQJCuMsn/M3wjzTpgtTAio=;
	b=bI8kfUBtoup7vPlsQ4zX814X7E2vGqfEfqMFtoStog2Fjko+Wl16zNJZk6TTLLPAKWDf
	 4sDAO1FywYsthGfdWEILtKFcwzrRiULaiyeUL84RzPymNG06cE+OgfGXo/c6qLWPcWOXY
	 7re7TM5nAnYhBCiuhGFLgsvlD65YB57XmK9coYtKgId5yRDVUk6ndaoMjdVmtU8bYl9TK
	 WGfWr6nJrZQdRwyKI3ChVMd9zPrtqWpmIx4W+W4yKUb1vGa0rrJFSViDRtxwVbDTFPyWs
	 Kxgo1n17RPw7pZj9/okQhLOVjZTFL97aYtzdrjQHoLpaq/FXkiPRAtapcaXfI+LRNww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="PNs/BwG8";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C904B606A334;
	Mon, 21 Dec 2026 13:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C904B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PNs/BwG8
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b410b91;
	Mon, 21 Dec 2026 21:30:57 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	Frank.Li@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	jbrunet@baylibre.com,
	dan.carpenter@linaro.org,
	johan@kernel.org,
	dakr@kernel.org,
	rafael@kernel.org,
	driver-core@lists.linux.dev,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH 6.12.y 0/4] clk: imx: imx8mp-audiomix: backport devm_auxiliary_device_create() to fix reset double free
Date: Mon, 21 Dec 2026 21:30:52 +0800
Message-ID: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa298cc525903a1kunm3f6adaf1fd25a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0IZVh1JTx8ZHk0eS0xCGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PNs/BwG8ITjp7Q27tpZqwJumXHPsnjoOlLgrv0FDhxTpswtWs1sc3AVBL0ycCRGvpTc4wg2jdl0xgxnhFWyL2x7q6BJGqqACPqUZQZz68QnZ01WykxFmcL5VrLKLI/i4M03CIhRIfk54o1TmQtw5IsXw4o+1gvXD6pQalnvU8zI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=SDOX4p3j/6ghWG0Gd3IB8pQJCuMsn/M3wjzTpgtTAio=;
	h=date:mime-version:subject:message-id:from;

Backport devm_auxiliary_device_create() and convert clk-imx8mp-audiomix
to use it on linux-6.12.y, as requested by Greg Kroah-Hartman [1] instead
of carrying a one-off stable fix.

In 6.12.y, clk_imx8mp_audiomix_reset_controller_register() declares adev
with __free(kfree) and also registers clk_imx8mp_audiomix_reset_adev_release()
before calling auxiliary_device_add(). If auxiliary_device_add() fails,
auxiliary_device_uninit() drops the device reference and frees adev via
the release callback, after which __free(kfree) frees adev a second time
on return (Fixes: 6f0e817175c5).

Mainline eliminated this error-unwind bug in commit 9d97a2fe48ae ("clk:
imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code").
To bring 9d97a2fe48ae cleanly into 6.12.y without known regressions in
the helper itself, this series cherry-picks:

  1. eaa0d30216c1 ("driver core: auxiliary bus: add device creation helpers")
  2. 2806c6b8f3d1 ("driver core: auxiliary bus: Fix IS_ERR() vs NULL mixup in __devm_auxiliary_device_create()")
  3. 6beb4ec0f9fd ("driver core: auxiliary bus: fix OF node leak")
  4. 9d97a2fe48ae ("clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code")

All four commits cherry-pick cleanly onto linux-6.12.y (v6.12.123) and
build cleanly with W=1.

[1] https://lore.kernel.org/r/2026121011-cover-gloater-6f45@gregkh

Dan Carpenter (1):
  driver core: auxiliary bus: Fix IS_ERR() vs NULL mixup in
    __devm_auxiliary_device_create()

Jerome Brunet (1):
  driver core: auxiliary bus: add device creation helpers

Johan Hovold (1):
  driver core: auxiliary bus: fix OF node leak

Peng Fan (1):
  clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to
    simple code

 drivers/base/auxiliary.c              | 110 ++++++++++++++++++++++++++
 drivers/clk/imx/clk-imx8mp-audiomix.c |  39 +--------
 include/linux/auxiliary_bus.h         |  17 ++++
 3 files changed, 131 insertions(+), 35 deletions(-)

-- 
2.43.0

