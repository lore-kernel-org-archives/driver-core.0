Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859873;
	b=UVA/57UOL5qb9SKEG8Ivt6V+pZOt/lIQr42isN55giYFDiM7qRlgJMMt3ROnNqE9tMj6
	 cz1dUfNXTL9+GXW3qoORXKxeW1pqOpNeTzr/RL5t4KAr2K1f4Zfxo/x2OwQocmlRf1ENR
	 y/gnH2H60juhXgOsDWo1p6D+H1V0AYYsAa0J2OYy1hrrMs+kEVnjiRKen5xtjiFMRZ+t9
	 hPH0a3DVT3vT+7nFb6qhfoWc3G81kD+nUO0jvT6/m8zDMXwUeav2htiCEP8T2RHaR9yUx
	 XRqiFNFhF64IeOzQExEAbJvsx+waPXsPrFqpaaqDId25okZvqDxfOeFB0h4O5HTttPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859873;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=WlgACdSxqsh6Rj+W7O5vZm8Q5WMauy+oh53HZX2IkJA=;
	b=fQA9abuKMjZWD+c1i5LiSskBNqQxLFhdW8MzYiEAoLnEKXgD8JqOFARx9h+Unin7BRb5
	 YSyKNbqHP6wFT2BTbhbojtNVRsI1Xa2nP+9mcZsGBJtToFxjv4JrIyGyM9/Mzr22dovPp
	 1ffrGWnfzHoLDf9VH66TXKlsI4PNYVl2RoPg7+9kUXcbhyd/yfXz40w7yS+jd+xjca0an
	 V59TDg4956y3reoryoORJAaNO6+O4cyc1HeuKwZkhx28zoA9NmFA0NCaR/0Juopp8Wjcl
	 ULnt+0DKsP50KyqXMOw42cWJOitG4r823WC026F1GehPw/HWqL6UcGAkN4n6nJoydQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Af7rUTdk;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8559C606A335;
	Mon, 21 Dec 2026 13:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8559C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Af7rUTdk
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b410ffa;
	Mon, 21 Dec 2026 21:31:00 +0800 (GMT+08:00)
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
Subject: [PATCH 6.12.y 2/4] driver core: auxiliary bus: Fix IS_ERR() vs NULL mixup in __devm_auxiliary_device_create()
Date: Mon, 21 Dec 2026 21:30:54 +0800
Message-ID: <20261221133056.1013075-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa298cc614f03a1kunm3f6adaf1fd268
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTUhKVktPH0NKQklLTR9CT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	tKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Af7rUTdkPF8dEnNt2FKifOnKicG3Y11pWcBlRiHytiRcxuoi975jm505orzMS/EtVl8zuKHKPFGp3ZZvG6FWxaWIY5WRHSD0y6azg5LVlzzF4o16GPwCL/HTH0qT5ANps/cU+Ga75j96udA40R8lUGIeebv4T8DfhwsY2Gy9+gM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=WlgACdSxqsh6Rj+W7O5vZm8Q5WMauy+oh53HZX2IkJA=;
	h=date:mime-version:subject:message-id:from;

From: Dan Carpenter <dan.carpenter@linaro.org>

commit 2806c6b8f3d1e406f2b7e3266ddd21100fbe7151 upstream.

This code was originally going to use error pointers but we decided it
should return NULL instead.  The error pointer code in
__devm_auxiliary_device_create() was left over from the first version.
Update it to use NULL.  No callers have been merged yet, so that makes
this change simple and self contained.

Fixes: eaa0d30216c1 ("driver core: auxiliary bus: add device creation helpers")
Signed-off-by: Dan Carpenter <dan.carpenter@linaro.org>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Leon Romanovsky <leon@kernel.org>
Link: https://lore.kernel.org/r/aAi7Kg3aTguFD0fU@stanley.mountain
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/base/auxiliary.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/base/auxiliary.c b/drivers/base/auxiliary.c
index 70685369f34b..9c86b6db30c5 100644
--- a/drivers/base/auxiliary.c
+++ b/drivers/base/auxiliary.c
@@ -510,13 +510,13 @@ struct auxiliary_device *__devm_auxiliary_device_create(struct device *dev,
 	int ret;
 
 	auxdev = auxiliary_device_create(dev, modname, devname, platform_data, id);
-	if (IS_ERR(auxdev))
-		return auxdev;
+	if (!auxdev)
+		return NULL;
 
 	ret = devm_add_action_or_reset(dev, auxiliary_device_destroy,
 				       auxdev);
 	if (ret)
-		return ERR_PTR(ret);
+		return NULL;
 
 	return auxdev;
 }
-- 
2.43.0

