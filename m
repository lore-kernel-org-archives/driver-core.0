Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317488;
	b=u8BhnJS+zaGPPO9+mmmFmMVPsiS4yYoB9l7mnZTIm8novg6N38NkqYiXPUNBFqY2KmgB
	 RaIydpaGxHWFXr8B0fXwTUA9AN7tcDHSFtO7a9VQoeUP3EmLueTvYPxgqfTVQm42O1kVp
	 4KA4AgYFZT7apooybw5wv+9Nkf1+OocEZseR7USyh2rs3ScoqYWS/rN9pXOWj5r62fLMU
	 rsbGYHtL1sMIbTDvPF8RD8u29HlCcN5KWM3cE53wwO4Iga4jv2/AC3PnSFT3QWGdpOLeu
	 BPvSShJbysXkRKH7RcVhXPRcFibmUXwQXhs88GiPNw1cGNwSk/eVZGrZWHqSSR9jkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
	b=CFky9IqeubrZtHVUX38SaI7VTZ0tsCyOm9Zqzxb3h812Jxi8I4HbCRxLUOYOspVou/GT
	 +36fpgpQM/GeSpHkS+gmWxnW1QhyXe0m3ZhSmBt6oaF4vwCUA5t+JvuuVXsdzj2jTy54X
	 mO0TX8hqjA0gbwmeNx8LOFBmCBrC1Mwy40skDMfcaHW5eGCgQYVJjglOocQdatyqklWHF
	 zAE+YJGB+7Vf1MflC9LRw3Ik9ZMbbVMF6RHfYj50sepaaWu9yw+eZNiv1nIhFX1jlLqyC
	 KRVoR5pSl6Z3VLMjrfQuz7xX/GjOYcoh7D10EoA44MVmI0LUKS0mpYElWiXTwWlpZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgXPW7Ng;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB70606A681
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 17:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB70606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgXPW7Ng
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJ2i3444737
	for <driver-core@lists.linux.dev>; Thu, 3 Dec 2026 17:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlS
	Jd2xrQqY=; b=fXpwB70Rj0/n2Ujn7l/iPPCAQnpwsPheyE2gORF47GEhDbd6KIq
	DQH3UR5FkOWm0ISkxMFl46Qi//3+vvZUGQvzNVHypjCkpL1RockArrMuG/qhcN2W
	ZGD7ThFTbLCD7Sjuz02FE7aQZZRjeKx57l1WCVjxprGMFY5I9/wMSRreYsfjpUkN
	Fr41f7zFsIEToyYICQ7vzGaeej8vhlY53+skhmgkwrsUap//zemYa+eIaBpCj3C4
	p9DKI1WsagNtyDafx/6vicdZX7XxxXx5/JYPG9J9e9UUoEA1d0LfhXnR0GTQd+ac
	duZa4cQc4kL+o18SqYDnmkt82+ai5NAaF7w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gay0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 17:04:46 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so3708880241.0
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 09:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796317485; x=1796922285; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=AgXPW7NggCnR5XPO7N7N/jwJiBK5oA1UU/KU76VF5qA/fdpBlDXSNAetRsrcnun2zQ
         KBgXgV5r9fHdUpEX5WWOyO3j7opTBbJ4Y9QgvEBy9RZqJY3lqqbq705wJRXXiEX7dZs1
         Yk4F84o0zauHhjFICEP3RYULElXoAL2FEfaLsfvlQWAmVv4tePhp02dDDN2VthfaBGb+
         47Rj6flOlCH4TCergFr+UAWO1xCcbULzxMs5Bm5j1mKzIBzRzbfKSQtbQ4xZd6jtaQDM
         mxQ5mV6h6iZL6BvkD7cvYSeqkWzg0CXe8l23nk/zr9KXTp+876RcARwtwp7u96wjWW7K
         e8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317485; x=1796922285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=OVoYnlTlwFITg8PNWVRKb5SJXYX8UJM0GguWvrrlX7tAk4sxmvJurzoITRaUIMnGVv
         v13tyI4bQ7zaO9PaOsWXcrRaj6lg1ub/ODrJLMo1Uq1Eh6Rq/JRW56EetZnIwrWRz5Mg
         l5R9vLx5LnKvIIY75OtqCfDP4fBA1LJfEfy5xMfAdomoRMWCXMQoQtCMFT/AJ2ymuTdf
         taakFP8+zxhBYJHV+byTHt4uIJT99Lioe4L9Zy7PZ0e3aVPtRT2u3ZOTm3QX7WZFP6mO
         1eUIR4rRX9za9eShSWE7XYlJyXEA9XcugtzSeugub4bOSgTrQZGTj1pO8khwlPHs69xO
         XKzQ==
X-Forwarded-Encrypted: i=1; AL+hErGBMr1hJXwJdbCKvBRh8m+IGIBp2/9by2qZRcGTaRQzGcY3Z/5fu5TwKS/XLHVxMTvqNtoXbvg0rrRLWw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+2rtGx0AcIxdIVYF1ZX2fif1B2MqWAVR0qvMG99W4BukdEAeDU
	uJn62SKHk5p4DdrnhwgxDvqG315FFqT560vllmbQEG0+KUyqTbKZ/awzsWjyCM8UtfW5ClA1giJ
	Zq2gS2dGvjE46QiFLJQLWfDUtsHDBD7jUacRGWZCmhLa5h4mqQUwhd3yD45k8nJFjxQ==
X-Gm-Gg: AZFdTZd7eJwFnP0EqwOne7JqXXv4X4KBj6BdQmwZbOo5gtD1uoGdozndu36M1b1zFHa
	RX3CJkmQp9PEWXS9KdUodf9/vGIkW01mHkW8RyAsBCqQPdcl+xRSFoqcSx3YDGX59TFu/CzaQk6
	IYdtZXkIv6j01PHY8xQDYRcO4Je7wjtud1lctZJ1e9KoE7S0diqE82ZrcuMvOiwlOW1yedls82f
	eCGqyIE5d1a/0oA4C6thsVhPIvlT8qtcjoxsAL7GzuFftMhMauKtxvCfgyagw+7mbyzCzXK208S
	KCYuK4KMRF5GPUs3bI7hCUzGjKMAvlpQYVH8XmlukZjcm93wtDrPVehTngBYxris7SKjxtE8KwS
	oaVLdh53PLGWpvXGpSE9aZTuwgqVYN8GlnPplLF/BjAoB+XuAMtxacK+UH76au7zTRt9Y79zk41
	pJnuaxhhj3cl+lU8Rru5zkRsRaCg8pa18=
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340989137.25.1796317485224;
        Thu, 03 Dec 2026 09:04:45 -0800 (PST)
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340932137.25.1796317484703;
        Thu, 03 Dec 2026 09:04:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm32133a12.6.2026.12.03.09.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:04:43 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] driver core: fw_devlink: Print supplier's OF node for a pending sync_state
Date: Thu,  3 Dec 2026 18:04:35 +0100
Message-ID: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: D2zFw4ZVY_CKdPwZi5ZDyzcdgs1gvG3Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX3vAN1AnGpr13
 7HxuTj42zYSGotaq7fk4w6eaTJhTZgJ5dq+RtClNCc8JYzke34S7C8DIzgTdg1lAPs3u1QPaSa3
 ygseF/Px9et4jDP7PItxJhKyEMArmq7vlPgOZePXlH9aYYZ2sfCP70D/tEAtUmI0INLQyiFCpsW
 qBIF/hU9297Lr4Md89EKOBuxP+8GLOcap7bH7PBstwb0gU3BGz+/bVi6hA5xY6ib49nqZgjiNCs
 VCPaGs57sbT3vqk7mamo3j5pWFnq/tZtbpdF+0oqfMqZmVwaO25x6e3Q5+qcr3ZpMQNGspkqIX0
 RoXsqVb37ifyqARCbSeGzPlrpUI8yQXX779Hh0612SCr1LphU1tWoaqMehAG5fywuGJzGfS/alO
 ExFxTB0UnPxdP6WSnykBq5vg47IstKFbKWHLvIvFeKCPHoVpr4fIR3+8eYFkllIiGLPNP4TgX8K
 HbDeAwjyPbsz+Qtjgrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXyNMlwNKYJiyO
 4sd/8Lm3NjMOghBdQ2vPnDaX5sgcFvfijLsdmf/nVw4mVZl2Eo5povOZwMCqlxIr5MKV0GMzd+4
 ROmfuXIP6NuGhf9U5tPBnwo5u8a2Vqs=
X-Proofpoint-GUID: D2zFw4ZVY_CKdPwZi5ZDyzcdgs1gvG3Z
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11a12e cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=BbXBxWs0C9zC-EYhXv4A:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The current message that is printed when a supplier is waiting for a
pending consumer may in some cases be misleading. More precisely, when a
supplier represents multiple providers that share the same OF node, one
expects that it's the provider's device name that is printed, rather than
the supplier's device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
have access to the provider's device at this point. Instead, let's improve
the situation by printing the name and the unit address for the supplier's
OF node, as it's a better indication for where the consumer belongs to.

Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..4737a6b2de86 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->of_node)
+			pr_info("%pOFP: sync_state() pending due to %s\n",
+				sup->of_node, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 
-- 
2.43.0

