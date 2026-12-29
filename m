Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558177;
	b=qoyfqrxdiv8vrTYoy3LjrYmLNOBIfmxJy+eqM3dMVyrByo9jEJdDgs8OI0zYjegDg7xf
	 6towSmVWgE3I019R0/J2I/frTOSfG3asqHn+PMBPUPRpJ6JJYHxfnngdWyESHnG/N9Pnk
	 gr/QW0aKKh8dtih2S2W1Iz/SpBs+32X8eK7VxbvAhbTBpESPJC/0QDfNTQLNuCJ3rfFGQ
	 YyjHGa555NGH/H43U+Cv4ntRFxlz2qs8E9TpQMuUZNO/DUWZexpGrJ/4WDC+1wykoGiXV
	 QWlqZNJXyLXJC8s2aVwt3eHIR9XZ5vu0x4xs4sxm+mAVuBtkuIrd3Pz4WwOefHh/Rlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
	b=ltosp3O4SV/SErk6hHYR3LyK/PSU2uZmj9ClBFde8qPtDez9vCVgoNHB05BhKZFEYY2p
	 LjGzy5fwt1PYumaKsVtP7d4IsdgOlOtzB7uUcGHBM0VoTSvvS4fNS0J+w0uGHbfCmDvkJ
	 y+IPA6y09vNo3E8/YePgpB7YkktuJaa8+4Sw5YLNLR/zu2SJI1pJahSlPJl0Q6RK37GbH
	 HQE/3MHM9+UEZzO55uAuuYZdgjw4P8cs/SKCGsxyLXQ0e9Rfam6PvIagtw4DPiB8xm/e5
	 jCAH5KAh6FTZVXwYumMSVetrUb94KVd+WVWTizbl9BM4yrQEz1B9HJSpBstCKMOEK2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZv4+Bb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B3F606A31F
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZv4+Bb0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkZi52697656
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sba09-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:29:35 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce138f05715so6061084a12.0
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=V5pRn/B46jjRsuDVJ86pno1gu5IatRb0N/ExrkICIo14Z14nGKKVSzl0OQbxETilyr
         zaSYkOjVtHtGS8BKjOSKsCWd2gTx2eBnclwGqbg31guriHVHdME6INzm9isM7JjeXBq9
         dSvT9SZSt660svV9vHwCqTErVfJjFau40a6n9AOCWmh1mdItQmtRnwpgXLY45F2JOdEP
         8ccS3ysZEONjL/eIZ2e0W4+0EcrnzzF5eyHYxEk4rH2AQNeBwiqcHBg1/WVf/m2wUf3j
         288lWyzJZbf321iGL3CwCtFNQHmOnG09BUe4+DKUBJ4kkDsSjQURyZhDIk7Dqfkhx/b9
         gW1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=lpPVSOI6wU9zWH+dBYNj4+AZJ/6ZSFKyF7Hez/WqsmI=;
        b=DC2waE2ZczeqpE6OE4uVjXGMPSqhMvmlCwXaSqwiQAiJCDhDJJkdn+evAbJ5Z5fWSY
         JXApBHcbObujATxD5oc1aNo5Pq/ZnFPJk6QLTzR2GpFDAAG7HWcybrwZd8zH+mWgZ5Fd
         U2w9kjUaCMTzCW8pqD+xv6k1ORYnVP4yknxKTrVeo3dALBDkW2bX8p8DGr1Amyozl2LR
         0D2p4smlYy/gnb92JYsKLmiTJAKZ21wj3K8UDNnL3Q7YuRcvnkdd36z2C9R+cFJSsOY8
         9co8waX6jPgs0/aNgVp24zWrF5XzUN+jB+Yb8qszVQzn5qFZamtc2GGs8+TNEXxNWD6n
         6jPA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=gZv4+Bb0cSCM0eZhGDU5kXvQSMEh3yNCg8ABuErzREA5E04FOLBvzYVL8OYUmI3IcY
         Lnbrpry3rtI+yWoyi9mHjykFkhiK7sdkm8omuuhcxGcbZmbm6nAsUCC35sv1OdCiICXa
         UFX2S1Sq11iL2nkO31FAR4j8l72EKJp8gfEIR1SngkmG2eE6GH0144dT0LGM/DKJrh8o
         XHwTU6yJvcfNyUuLJszTM4bSVIzIAObHI1TV6YjnJjyABh1ODPXMfIt6tPcya1FMZkf8
         YG78kOkGWvA11KBHIlw6CLwxdSGtbgBB8keZnLy7KedHyM2x1I4zyYE5cqjp8zCc3Wxa
         tDiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=GsCrHjMooU50MB1yZOM3wBDC4/Qc+A6FCuO2geRGh6ODL1TfQ0Pjllla1+ShBWBGve
         ONoePTgmFIaEQP5IUGmsMyNN2A+8Y03A1TeC0cFF2kw2wDOh8DzdA/Dk7F4ZPbe4L2r5
         DJ46dzt1jWBbFL4yt+fxJR5Mre6U3iTO0a8U8sTE0YUYidxsUXqL8rbK/T+k4gkk6cXa
         Pw4fNMmA9FyjXWOrFVPp9MgJwrbffkoB+R/JybaQvHH5/OicXI5Gn6GSTjyJOxxKg1/I
         V/WmA23PXfMx+CLoaAFlhWKVtwqQq99ftZGr3171JMymTW8kT85eima9WN3xveAbPk5D
         HRYg==
X-Forwarded-Encrypted: i=1; AL+hErGanQQxH7C9F08ny3E523DbIJEXlWu8a194mbc1nUWUA7Y+EKM8ixNeWn2xuF6mEE5bQtDjkcyugOe00A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpelHdECKWGmxdjOryzf7u2j76Z3W18acfgH+FJljgZRsmVlxh
	/81XByvJwzDbbbpyXUJawZS0FNglqmP3tSP4DsxFLBdOK9Oz7xKKtK75/2giBEwntvv4Odg8Hun
	vtwzpW9MMrXYSxMpUn8lBefDcLE5Zvz9uz62CMDhTlu0HUd4bS3JLdV1aOx5uOhl1SkCObjFZKQ
	tf7LZDe1mOV/ok3mr+ln+LzvoB5Xcx804o7n+NZvF4
X-Gm-Gg: AZFdTZdf38OlWA5NDfe3gnVk1V9XacboSOwVVuj8iBYz9IpzqZQpA1ki7sn+UDA+5KA
	XfUlq3V3L42JIPRfj6EQr3FfMwROgp450rkSIsaPtOHpCjLxoay2PB2Hd5//RbyXxAZZMIymH6I
	bQvXiITxz9ojqJ9my5hjxgxhhZzfp+ajzP7PbTqrPo2anzMctQZQFTct0UKyGW7rRDwez0
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722709637.30.1798558175175;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX7sxX2+Ls82FG
 6dIMqNUlG3EQgp+tVVwR7W4iX7XSDrNk0Qr5saJeW156EAdnagvp2RhvR3KnySwakY+hkxVv7I9
 WYdYCRipiQ6sPKF6VoNev5oPJEndc+k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX99wCFdvQdc44
 iTqG2TSAxyP9zRmyc/0CsRnlBWRb4kZH+YO9bn3TDzeW6CX1Rx1PVjhV7dSdISqtNBV0DfmMOM3
 jZ/984Z1YQiLZmPqYxq6T72p+qzamocR/m/7TfYfIvgCocfytl4JSA88ojmu6UlZXu628SN6arW
 19y3HCTV1PUAmyRRdZAY47In8zLiB1jak9B90eaoUq6nu8h5Im+cXtnYCFVhP8gwScEG/z0r3Sb
 dExERnd5Fx8DUgVvEnTfGp3/q83jzd+KoPebiL4t8gXmfcx0wN249ATNFysa6UGg+K+OUMxN2ES
 aK3D5LPjN9TOxdSL0XiJ82Tn0VStmpIPdoCn9plnq1AeP8pCzcvR2WpMufEzcG6IpnyoB02k82e
 H2HfuAE3gcM7fusFrGuqmvAVyLZXIAN0+zf3Zn6ajowJzznrIe19VGRDjMYZ80Ifc9I4hC7F46L
 WTVqswSILhBMCsfJT2A==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d1e0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-GUID: xG3XwN6hnmPkS4RgFHie4o-XgmNlFqkj
X-Proofpoint-ORIG-GUID: xG3XwN6hnmPkS4RgFHie4o-XgmNlFqkj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290061

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe
