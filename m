Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558656;
	b=wSCAGEz0x4cNoVEa6PwR/WYZq/aRLFig5Emz9aD2rChwx0AcVRQI1bpi3V5tJgugXj64
	 6MIlLghiiwzm0ePdjSs0rBHiagNVBCGMaAVbtPlwM8XpqX+DJTf7PwfE+zNtSsv8FUwKW
	 J1u8ISISHEVPez7x0QlzsB2MSlhy2A+Xi+czSBlZZaf2CRuiG4aXX5tBwwet3WLwwvCLw
	 NUHQ392asJmlWVPxTcMaqPiNTHuBQ5fUiYbBDBowqVYssp7tFJJfNqf6Wx1xKUbsvbll1
	 GNw08uA0lzJTiY8Vyo6UGirUtZ4H+6Ma8ZWm75HVWfu6CI/TCsnxsy0v4EJSksyFNeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
	b=O5047E8K0g64UejmHCEE84U1U+PJeikMCvP1/n+egOTGFnD6iQC3x2gEq/TsvO6RZBCs
	 9ZCr+AetUXBnIgnwZp3jvV0xYO0XjKWX7bhfT1/yqP1BbpzlpEHIog+S9YnJmlAYdpbIe
	 vL02isHpTQpa6rtdspSA1+tVj2zOyLzuylqAD9yg+7z6duZlkF/emQaaCImxHP7W6gOgK
	 BFzf72CqyQOculKXNzW6HVJBuTgyaUNtGpclo83KeFcO5l+kUHpyGXo1smf+TgyfDGQF1
	 OKcBApouMNXOS0Wjr9ZUN8KnDiEURW6y/YI+4/m/guLPOYjobT7vaD1bE9GuGk1RchQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="krQ+l/o2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ikw2Cmci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA53606A682
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA53606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ikw2Cmci
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVNJo2048495
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstu8fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71af31576so60047385ad.3
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=Ae9aBVIDCkeP6EV7RB/ML+jaEEr4dlLztHK9ryhc3lIWkOA1bMBpbSWp2HSt71/UWg
         7iGWsQKjYgO5IHIMyElwColYZ+ziIsf4d6ICZ8vFWgs2AL9i1BA6VgEh01hz2z0GmBag
         UJbYmmkG2YTz9C9zD1iSFflmDmdtIi7T0knNk94hr/WaHKAbSnNU2bXTzr7Nu1X+Pe4R
         2T234p1GutmWGm76Gb2q8ojWx3jVjaYTIrNzoelv46/nfe8UT5pT9sjw6vTU3oq2ysdw
         lwiK03qzK83O07o9vtM9AiPfIGZujGgDfPXkWohmLGC2Amq8Sk/JA/PJsz/JyCyeYbaX
         8wew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=oeUQqo01YZWXw9qzf6RcN/g6SzqhO1N8jkW5SPvFSk4=;
        b=KMI3eO+C3D35qMbkpoVJdOdRC470PyIURgZ0WXnMPNrHIkvmnh9IqdilieAOxBgWem
         qGMO/XYi0iBiAoqn8jRgraYw2nnpwju3wYvMCSw7tGzkDEgsEFEO5zCpE1U+KLvA3dzR
         GRrEoCvFhnYcH/+9ndZ98PPlQb+QmT4SdWxZ92iUAPlc/8DEICBZo5rRIADe4KPuvLBg
         EwoycJTHCynRAHS/HpWpx4Uq9i7k+h48aOeXQE6rKuof6imEwHNeaZil/nu1kyO7j9vF
         BnD79TTQ8s/VVqmC6uoOIgmBx/IN/rWzVWWqDwThAqB7wonqQ/QeY9QL79HuUKb3hL7k
         DwMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=Ikw2Cmci43hkzsbef3qvK05iUt62zSGFvpbJhhMPQQcMM3JMv4Qt3+Zb3RFGxONkGE
         ek2zM7DG29o11CYKPjlrLDfsd4Sf1nOX26+l7OUNjNPqUO1PXBn86CETFmdExubVM0Zs
         E7OlFJfnAZ5qbCTqNcwB0lSlG9g6hgoiL78XeLyENxUDQJMcQvC721xIbcFAu62VnaBo
         SE1z1fGA0ay8mxImMxpITn+xX66JVwZmONd8Km2MbAzqr1KS2eTCupXUASY5zcwuyMal
         S5xYU50DPxUknmmm0wtc9FLVu2qHqleBqVPgSoYq4pOYIxEfmhUlWZsPJd9YZfgiUjBA
         Iwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=i6jrQgHvNGunXHS9xVfvyQa72ULNmKrS9ToJPi0gZzJVhtS1KEPQDdoRYY7NUzDSSc
         tkJgq2nUrfqE8al+fQBNXQhvUefZb4a6pWqp899G68p7tyfm6XNTM6ZjdTYiXAmyl6Q0
         TOV12NTObD8JLg3mYyUgYos8VVt6Cf2GPnDK2QVhYYJFbRyQHLqr00AiYSo19Xa5Ixr2
         Cf0mMWKot9IADt3CCAaeZefITP7AMfKSJ8U2wzWpoHA8p4sym7gbcNiqDl8wMXeugoQs
         vuqaFtyDyzdSiXgJbhtqV5Pa/74CYVEqLk5xmQFhI6f0wG6RmLVzw3TC1MndSM9q4rVJ
         hbKA==
X-Forwarded-Encrypted: i=1; AL+hErE3rWj6DLePgFll3cOf5yrP+MHYrj/ZTG987DZXTEbaXgu6PbJ5QqN/fX9K5FIpNDIRDjBGcqlM/bmDbQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGixaaQe4/5PeM4UmPtkpdaLG8c+07046nUgo9UbeBjh/TKnqgt
	ADaYds8RrgULC0auaiP81k5tqr4FrlGASmY1veO7Nx297xAGYv6Mz7P4xJ+FvPqDcPyeZ20QJ9a
	OO3EADxNDOVPttE9cGT/b1/Xu9+g67P2P/rDnWRWF1JVlUxXL6MkmORsAGAnba6BKYmsiNotktP
	UFBbqbyEgr/IRBcj0uuF2PzURgDIixyqOLf96iMVwU
X-Gm-Gg: AZFdTZdTPeZzjHipW3xc37KVIRg6WFMmmqJWLsR/i0AK2y8wX2BpfeD4isXbhl6RZEe
	B8J4/g775uoQDhkGxLY9EnFRrYNjhPTqz9LnKkc1mSzFOo48cpo0+A/Q4Ml0ZLRcuXEEQI+8Vs9
	xU640cISB+0egvEVQCchyFEee20okTNJ11fPD/rrgUtclyxtRD7Q4nOGW+/b1ZYXtqWtmv
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969435ad.38.1798558652981;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX7HTecj2P5LK/
 xpD0ibjlmQuIn2IPjLCWR0XjYWKiTZS8OoFdOC/f0DRKKLR2d77eiO+ufm42qCmtgUkugVS0+bt
 jt6rDYoMuELdrH+KZz1K1iiMkO82EZY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX9TDEDa3sw1At
 JKwsPg+ku4fTzOhIccr2SN2iywXBkM0EENYjl8xxmG5AC18pEOLdUp0OU8EfPf32mV37NfLiP0P
 eiXS5narN94/sc/Da/iQPVAG/vAfJVf+fUArRZzZYERvwQEFvlPUJRXA/w4geUTrJR1niQqf1Vt
 0GUIIaqmFN/mEqoo4adR8FNRgiWHqMxPWKDyOYYRA6xJ7kpQq92nBXKog4OOaysgZd6VeKPFH05
 D70bpIVGumpcfgMNK9qqRWdMddISgEaM0TI/5XjY8sZzX92uToFlhOQiXRtwQI65c+/hrvuyTqM
 NU1YmTjDcyszzniMedrJktkLGP79eFZvxZtVWbhf+7NbNxnle9jlFsaGOAqppd7NWmiebwnOVnP
 1oN99vNEAVjEYTx6mX6n+0m0XgjyyFeu31KQONo59+fqtCMXvPYEIrPNtAhKA3TKOngECbnVfG3
 OwU6f0oqzdKa3X0GBkA==
X-Proofpoint-ORIG-GUID: 9BDGKpDFMDqC7dsnt2W7TGvq6-WFnPwh
X-Proofpoint-GUID: 9BDGKpDFMDqC7dsnt2W7TGvq6-WFnPwh
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>
