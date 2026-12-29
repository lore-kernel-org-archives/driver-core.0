Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548828;
	b=DTZtY6DhhQD9nnUyIm6Pmz94iqiFM7lR+9rprJZG+FuokC3J4L3tWnvNRF6ZDnj5cLGI
	 /wn0n8mrpxQdYqegtsN8bqGgkEtNHYotoOSTol9A+pXFYy1sUPyQr2IcdwFqS8BAwOUUT
	 3YSN1Mwx2wzl63bma8wNqKUIqtGTKwXRHnc+nX38GmAfhBpvUNZv7tW8WWwIlOOdDijeg
	 BELenIAYbUjqmp6AB3ihPC6i1EC4O89CzRJTlxR+JIEMOHRfLYsvYpFWsoqPSDQ2frtdP
	 roJtnPTh0+tlx66Wqh0G0OEEbJuKbKwBBZFOiAdDUXtQxsnkH9dInwbf/peVnsUTA2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=ovFssNmQqupFxVGRiQbh5aqjjxevqiYKXhKt+xWvEII0E7DpwcoR5s6cdD+0uZkwWP+k
	 V9J99e6X+isdV7eLkFQDvZCejj6qyaqPYeTCb4Qy6AHI5pQHWEAjEhwHBtgxKYfcG+V7o
	 ljc1PhB6YJWo+h2gA36lT/Cll9ZkAd7dpfLDL81G4uaKISLwWMGkMiJgVYhHprB+4BtUY
	 pMDhTyNWS16BB01mcaWBFdioa/CJ575OLyYEzygMlK8H4BUc1Qmg0gohugvKV036nPomp
	 OL2vAQWMryMmWr3gxAE/11BUxbrSOqWnYD71VUGEEj66didy1q/3huST8YrSzavGl5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqOHXsYm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757D7606A69E
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 12:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757D7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqOHXsYm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBknpI2697913
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 12:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3saqqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 12:53:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2b36c3b16so1454145b3a.1
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 04:53:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=q0cx6x6kkb34aVl9DYH7uGDaxYfcj9kgedCOqEJdULdiZMxrNe3wL6oComYnDE1Npb
         OcNuM4jLACDy4uxnToVZNBaegBe5eJAlpHpERqHQ4w42HFkf26r3n9bZgMqhMRpLo3vj
         02MKoLzrhyXMPENoFVeC4oR60lWiBMRT0HUAyDeOqkMf2bTbNofnXfzvuOhSVHKX4jf6
         rJ7iUFiQbD/wEdXzr2DUdSbUrYWBgBpzVjJxMCpiVnEe0NQiF3msHltcRZ1ufXbJ9kP4
         YRSkbZYmbQiZDkDmtc+6Qrzou2qiax4gjn+rSxD4fFW5vtftuLYHd1F+pLpW3jBl8cdK
         fwkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=dGNnO4VBMlbieJIJaGf8ijvr3hLOKytl3onVCuPb2Uk=;
        b=n0izzzygzExOVUX4O7NfjYSyOWbw9MeOzfRXyyHsspgzthd1yAZ8lcLVtja0119Z10
         ybfaPJ9RgAiABjjfBjnDtInIAnvgD6Ei9wWoyqdNme4nH5TLCsCO2/JFewAinMbNHnca
         8h7vceuEm7JFicLJXl9fsAh91j7I4F4NdQ6NqaYQcPSDBmOdHbiMC+z7vNJ4bCbJe6Jw
         H2512DhzFuwACojxpujkr/tgUsiSA+iITnjbo737tT2zSRjwqM7xHdL68w8k1HgdiFuL
         +yTMx1rdDulv901s2xdlE9yTwKBocuyk2IesVZVv9meUpQ3nR0ddx0jwAtycvtNdkO8c
         J//Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=UqOHXsYmDEGnkYBcctiMFUIYzCp4lfpobrNfs9Mi61vKRGRwSFJZ2GVLkSG4WzjpJb
         NvHX/2zcdHCG4vLdLN8CsfeauvmMT088XE15R04MlHk6+2QPk5QCLgyHJdC4y/FKx5B2
         nA0AEGc8tXr/v/R7cF98muLqZEU5KjRbmSyPK8m2UTvlMWJs5ZkpfPhoSRy57jNNoOwS
         GuIe6dkFtYiItWM249JEcW+J9/8PuoxdLPoDZwx8WdHC1ryYvSZ0bgwqZzm4UgX/mrJS
         c6KGo+zQFQv2b/Hx6yUYqivNr5lYowDa8ky5CUM8gFomcqQYMUVBolPz6frDNpK1Qns9
         Bpfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=grY4lonW7Jg5McOMVved7F1p2y+e8YBihCY2xjW/dsXmHc/StrM04Rxrr/XxQvAI/d
         G2kfIB7GURpfXcPYukZ4LWz8/PILsPXZoB4UvPpu8owDQSX8GKr1Jud/P+6R7niLArGG
         TLOY4B1DTmVTjkQIEBIQmhF5awTGlPq1Gfs2eBocQFL8w4EiN9Q/537qKLBgqHsEdz+0
         9uT29VlN9NdvSBkchXpl21s7p1CJWh9B94zeit3Q0z5GkeweJwhwqq+VLevMVZ2n6nev
         B0lxkiyXUDNEjoX6Y+Q/j/oe79sQqTzwf1w0H2eX97+g3nYYhYewoAEsElVepSfoqZCj
         OCkg==
X-Forwarded-Encrypted: i=1; AL+hErEALVhREVJn+9Ql2oj5nJ5DEuudyq/iSCliZQj0bIjmq/wzb0p/Uogde6oa5VBSwXLIdYM7TVFMbLuxMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlzw2DEgh3sDULCm7EPtqQXARbn5q5XQ0FjxjGQMg15Vi+fxVT
	GMtTdDHae3ktKM0ykdwsF9RHxQJlSh/H7btvYTZLz2u9p/+eYOBn6SeDA49adVDP8KBmNGyM9yk
	Kp0FjgYdaalvNtWx1u3atu87Qca1EzPPJ1ptQom611H3udX4w1PCxl4TbDCdk5rU5Nl30CUezZ6
	KU4KJ5TX8n0Lv9hEJPBa4IoLfIcE0kcNGOewAkTqBg
X-Gm-Gg: AZFdTZetXQw5cwa30AV2e3jpwvXkmVrh+ag9htITFRXGFMLYvw5vf56honK8GHS3sZB
	xyzJAe/1BJJSLuuvkcsiPS6YKWaGn9UfQLOtYUaLLsSRU/fg7z0JHA0PFp0zBuhaU0dfyehRGKg
	XgTXSTGYSdWlf8SdGWcYCDLnBGJqiOw1hYwxDB1Vutlhcv0QpP6RD3oT64UGmtabaJqgYL
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867487a91.1.1798548826280;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfXytF3NCUYGps8
 8/ixrEPH36Hkgjxmm1fqYs6ANn258oRqxDDGp2pu809n64bxyTiPZDqnaJ30W2rB7rZu1fnRpM5
 0U2qwi21CjoZPj25SGZfdsSUaHOwtRk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfXyzjePLc9f2QA
 de8Fy7A3+HQ86neK9lfSw+R6T0nvxuvTxgUKryIX83gfrvL3aKFOsjhyBFwY9joqJt5rpDYAedY
 7levCMNiRnbFoaWKcz7m0S3SV9nkeW5sQgx2Q7nl848QhUDUN0jdD1Q40xSTqOURLnptzPl9a0U
 2DyoGpO7sl3g1CC5iTFolgma2swduJeL8aZSMzvwhi6YFwbkyfXT8L8B+nTHvlpg6PugHpy1LTN
 iuMg+tlJ0rLZ66htzN8hU3bvEQ1b/cT229DKbzlAIj7IDj6LlFi6EQ424z5O0GZmNazBKA0t08v
 O3Cvu/NfXwYmH5wZzzfoLWeBwpX8nXh6l60qgDfQjUF8O6DVXhvb+7IZ4+sw5LUW/761BB9I7Xc
 L1i5bo2QfmbftO+anB/t1f6QJdp2IntrUyN5rbc4BND5AG1m9xC8OumnQ0M75L9buXAkF9muuXS
 IuenPm2H7Fj1VNA6hSA==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33ad5b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 3fjerxu8XEQDLJk_uSj0MgEZveXNJcL-
X-Proofpoint-ORIG-GUID: 3fjerxu8XEQDLJk_uSj0MgEZveXNJcL-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
