Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752324;
	b=jlz2C3tsj9e4LTuobFBE6ZRLyO8B+FPfLqlPztMZCXlUto/K31ybYmbeiRec15qSaSwA
	 xy+vZ5w8igjRVbzl54oVHWaJnCRX9YresYVkuci65riWjQOf+6NooW/LAKvlA86s8UVJ2
	 APBvBV59bFdfsMUoPcPEP1UCtGOjddvHHl4P/tJJAh10bK/oTjTYnJO+WbkPp4T/PGLQt
	 gknpk1mU3I0/TbsXFX8Ei0fvKldfKOJ3azhoDfgGDTVmnmLMnJWw2vH2PGQc4tDT2w2VJ
	 vrIEGrzxivP7jtNXJUXxKbsLPj5wpU8rR54EWvsHUCWsFxXXiiV9AtSvfl1j9ATBclg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
	b=wPizSJlhw1yAtUw4QIrSZvtuCc6HU3U+lNh+uBK3+Mjq9hgQrQQUygtyAkY1pOxQl8Vp
	 CtNiClEq1Hay3Pm2lrojXT1tjyoXPLuCRAa7RdjVbgOLBrGWFQBR6eud23lLOH8ymQ7v3
	 +UxZcB5gZSOzP9NvY1UEeVQOuDfEfkzATmFl47JgA2JqfPlWaSQHIf5/MXrK98ENn8iC7
	 AaQT+gMgn27EdpogtSPAf3FU4yqJKyNmP35zyPujBbmwrvv/tkTeMxiJwa0kVBgAIDffp
	 ATruhh9qtUCsCUyZE9o6oMf+PIPaXGcZoah7AxrcLL3tSdHj3+hY6UDTvYx66/v5YRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaPUoSYC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38786606A31D
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 17:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaPUoSYC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLcdH2325539
	for <driver-core@lists.linux.dev>; Tue, 8 Dec 2026 17:52:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=; b=fYM6BY0QzgVfkjYk
	sAaNnzI+kF7aJTus3rByERN2u1YD3zKH4xwrNKooa1kS1wJPz1QlGf3RNXvMTdDc
	5Y2rVKAjBYEUb8CE1k45JV8JnG0knKjI//aNw4G68Pp9Fx83ADpFN7ixaaWE++hj
	6vaY9/BXUaZJHdIM28ppKjF3t55nbrPIm8mQ2jo/qqg1aIl9hJgZ3KK6Q/BpVPVW
	CCoUfAXjI5KRyzaWP3Yt+g+bAFwq3H/szdPcGg5cELj8sXt1R5607EP0WhdEybVV
	HUveJvmjiYarNEB7Rn5bkVrj3WFXhAqBx0b1Mw2v5sJP83Cx4TP05tH4PjkwxLHJ
	DwJ+MQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fm7c1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 17:52:02 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so46559a91.3
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 09:52:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752322; cv=none;
        d=google.com; s=arc-20260327;
        b=HPl2WB9RG8omhgjIDQCnh7MgzF2UChgRbXBDlBHWrtoPNf4ImEaN4JoIWYTjH9lft2
         dVYTt/4he1gsysCx7cgTIIErro21uI7RgNZorepc/ecd+yBdnpJFwgwjWyXYM0YHRYJD
         7qtsrmvCpa/2FjLRBQWXDoLUb3InEWBebPKpYwjYtUdWmLWXttKWFW6JKwI/V8JRaiFR
         s/h+H2dq1gfpmv5vJoHHrmpbK558v2Hez2bgcWViYttwfLv0k+A+T5iml+XJxlD/VsQo
         bC/AV88cdhxgz8rn/imPTMQnpe7+WV67K2mHmLc/UIjOl9HB1lv5HlDqTGcclCCsgeoC
         ZeaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        fh=okRGEmaRSakMJkaULTGk2u9I0JEvF9SHUE479hUFDIs=;
        b=V5If2HDTEO0x6o71ZYMC7v60xnpw5R/JtuS473leyYBNtEQE005ATlP+JCFAho5Xft
         TaZWG14cVnYB4I84yprsDwA4Yvf1inEAdo8WQd1K6f2IzpEoEAkycagQHksp2M1tnQo6
         +Ro6Dj2R4KtvEIZrjAeBYOfJcryxSoJE+rgJprBFpIifupK9ZO/as4aj1EkuyEgTisJj
         acMh1Qr+KLr37AS62KZkFiwWcfPTQKeKYfrtwXV8WwS6bHjKC16oZkTFuTGDHaAuFVru
         rKQC3hjPjpmW6El4ENQsgPlpWKhDZzdaEBNw0osMg9MBvWekfLD7oKaxEw8juXsY87gD
         bi3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796752322; x=1797357122; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=GaPUoSYCynzrJG+JbqUnRvwEtl9kWmj9Ye5lxi2G7ZGnHw4Q5p/9la0nzBozcjQ85K
         Psy2T9oLphlqo/CpcYi1k+88c4eesWaYAw5UUc03OwGgSoSmOcWBy36IKXY96NkQGbBm
         JT8XfbX5D136jkGMdv1GiYSaz732w+Ly/hrAlA1W8f1Zgpr6h7bzwyslMLKv5R3n7eHN
         Xbzxog+Xa8TPWBGCXb1ivu7hDkxX2YaNi0eWfaSRmZgUhHSV2/42MtnhFyAGpcIuRlJq
         UE/dm79oXjcKlqNYKBp/lbJtOcayei0FHMzx8ORFRdoRYJL2QPG8J/a+GZRL3dCfI59j
         LhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752322; x=1797357122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=ez0icAUD6AaN2dgJNHqpceLYO3hA9UmgRsL2eYXsSEH0MDxlrPEnimEjdP5/qZERte
         yvne+x1X9Cl2LJv6eZF2/ByRjV2/xiCCDNpvS4JX5UG3RiZkXBJDVR5jibr6LRnq8Mrv
         1TNw4VxUm0m+iaS1ycYA6fO+O3WkeK/ZI5M/iqiuI4gvkLcI9TcYbj7O5FmoYkwX+pAi
         u9XuVmSjxgcIxHtqCHzFlxMvCbdarEppyoPwRRCYeOliXQAzJPNgMXV/kEObFm6WUcCB
         YZ93IlDapm78fcioY7zxkhht1kYUdAeLgbcLoSIu0A6LAnnNoqHCR2+4jrtI1Z3aP3pA
         pDNg==
X-Forwarded-Encrypted: i=1; AL+hErGNAUMdy/LC2ACZqA7phiRNmQPd8bD44EnqQhMkaMYlMlsMnTvgrW513Jlbyly4PV1wJsm0EyS5IUjSDg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYDS+OWzLw4fka7aqzpsSRIWm4NIT850uF38XmdQURCgEEA1Tb
	e5WCpi/SZizx3PD0OuuSBhcc0FyZty5Faa8zOO8IOea2XJG29wzqoH8ERupe6AfWe+GWSeBe/F8
	0U4qxKBfPU/f1RZ+MHStrwer+ez56HyHzQbAla/coBjU2VeptTfE8GwmegSh5qWFiAzbtIf33zx
	5m5+FgC1X9zxHCjAWjI4I+57MeIelNb98d2yjo4nm2
X-Gm-Gg: AZFdTZctIVT2u2touKJ1Jlk1l0aH7zwQ/or7HKLflES0xqj5KYfyb2ubZlvnLwz2zxe
	W201021u5G+IXnBG9XLOE+k2lc5SBn0W+q+fHgIEvCNKCGak2uc25pKtM0FjsAZs7RnYXwst2Ia
	dFHPpHBrEQ2j5uA920rkb21ioFPyC0bsrGMFHg+03bGK3pw2nc148+M4tOSw==
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b86f70bda5mr302741a91.38.1796752321644;
        Tue, 08 Dec 2026 09:52:01 -0800 (PST)
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b86f70bda5mr302714a91.38.1796752320936; Tue, 08 Dec 2026
 09:52:00 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com> <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
In-Reply-To: <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:51:48 +0100
X-Gm-Features: Aa3M54p6by5-1iJB1OPnWyw_y9dDNx5nEmcpE4Hlid440_A9WUe3V8gu5s8x730
Message-ID: <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ZOO_-g5zYjhfnnLcQF81nLCxmzwNWGuA
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1843c2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iGE4LVcldBFdBkTZIm8A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX9p9rSppdnBLb
 RNd2wsFp5/h5FAHlTxN938qOOcGqe/tsof6IqmF54IyXIsdBtC2jqVdEzSaC1o93nQqPyysIzvZ
 S91/Qn3cKiKSbpjU2SozQZbh9h7xLn0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfXwp5D2G2Ppsa0
 DeRflr5+FGicBewgfmM71KmSEt2r3eaCOUvjN18lWuTWaH/Wd3YfG8oZwFxhCr6ajzaCDJk8Kab
 P855qIYAOR7aKvIxLkZQwb3+jVoClormlJ7caKHcZ5qw/eYXcMx6uJEdzIUmxd5lRt5zLNHkGpu
 RjHVqmAQqpnHnhoqQ+FWoiBY6N27VcMd+1dfK2hd7il6ZwdpG3GAugeHteRBkcOPvLOF786ttAp
 i1j6SuVoQQFcHfnlp3FKifUjS7D7XiOz0g7I9SapW7kcR2byRyIMkhIQxP0q1XSFlOTQ9TwuonE
 oN3pOpi2Va2nk8EteEliP5kHnh7NPovd55n0Y8tFgoS5495YJk7zauqPDM2oYAcJ23bYIt8pKkB
 KeBBztC1uCqWxx82VX80Rc2UUg9XCjDgW2ZHK/FgcLTjhagH4JzpW/lYAE2nyt8OyEMUPNUqnv9
 1M0rQI/q3wwKnr9s0AQ==
X-Proofpoint-ORIG-GUID: ZOO_-g5zYjhfnnLcQF81nLCxmzwNWGuA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080064

On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> Thanks for the update!
>
> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> > The message that is printed when a supplier is waiting for a pending
> > consumer may in some cases be misleading. More precisely, when a suppli=
er
> > represents multiple providers that share the same OF node, one expects =
that
> > it's the provider's device name that is printed, rather than the suppli=
er's
>
> ... the actual provider's device name ...?
>
> > device name.
>
> ... than the first provider's device name?

It doesn't necessarily need to be the "first provider" that becomes
the supplier, as that depends on how the framework decides to assign
the corresponding fwnode that is used for sync_state tracking.

That's why I decided to use the supplier/provider terminology. In any
case, I leave this to be amended by Danilo (or whomever is going to
pick this up) when applying. I am fine with either wording.

>
> > Unfortunately fixing this accordingly isn't straightforward, as we don'=
t
> > know the provider's device at this point. Instead, let's improve the
> > situation by printing the supplier's fwnode, this should at least avoid=
 the
> > confusion.
> >
> > Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >       - Moved to fwnode instead. - Saravana.
> >       - Updated commit message and added Saravana's reviewed-by.
> >
> > Geert, I didn't pick up your tested-by as the patch is now using fwnode=
 instead
> > of the the OF node. If possible, please re-test.
>
> Same result as v1:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Thank you!

Kind regards
Uffe
