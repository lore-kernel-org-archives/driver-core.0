Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558523;
	b=gdM41p9d7d98REyC297EpTa95oV9c6qBTQ0gXbQv+rAC3PINMyNo5813MvBt0Wa9e0/S
	 3G58DUnUJ88wFnzcqqh3sS1MHlrVPRlfEMRoNDbdSHPcV8qrLwYjIzd85r3TwYZWNEMpP
	 qaUh28W7WIZArbi8yZxuNr2vj1YK472AxyAoiOTRbwbHiZPZ83itX+uRiCDQ1gijRyhNW
	 xkd4qQxByU3YeQ+JjXiOyWCJMoCaTUoLrxtuixgjw2XHhnkvJRN3vyExWfSnLcze3QaKk
	 6CkzlUbE5F+t2VY2CIVn6k1xtLbE5xIS5PUDv8lz8LeeG5TGUvnysauFrKC6vmTj+VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=enXOeeSHiySXVN9TleL0WB0MS3CB7xcjzLvVCRCiUcIMXhTBf35pZU07rVgEzjRRqQ4W
	 3CLK9cyp366gRI+vw3Rcz3AT3VcZrgpT9KF56R61f1ZSf/u2K3Pq9542zS+ZP7+8bdGYF
	 5rgUwvgcc9axHBwf+rFBLk1nJq1bS++4qmTo883GtX5zYr+08t3UEHP3mUZJmZqR6nP+E
	 g34mhUntpga1s0ZOdk1eWfV9hqUvnay/nZpz4nbZWVKpVJC2TRpRyV4MqxQXjkYjKjIf2
	 qp8LtlkfoOG4VX8BvPeiXlHmwFP5iqsVeL42mTZqMxe1bxASi3G+y0q/rub+9grRtZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxk5RPsY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CE9606A684
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CE9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxk5RPsY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV3qD3427630
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjxxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso5538699a91.0
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=E8xOabKBZcpqs/2mk3nQaZstO1Fa0XFJFQxEg8kyKd38B9ge0UZNIajYLrPC1Uap3m
         yQ0JqQQ8om1BCoztq9sDEKALplSkBHjUGQjQYVPbwXQRBWQ2ly+BS/iUSLgTT2Zwzt0C
         YBYD6bVmOYZWA6D3hsdJueey72oTHqlDP1pCrL5/+erEVlEaOLJ9iqk39lqPKlJU2Wec
         GFBSp8Z6MTId6v1SwAmjo85OWxVnXFRBelOVXX7eBGeQnCihfMXcNcAEPR/R9skPMag1
         VVG6zdGRIrIEsxpQVwCZXPUIItbB7yAY6yhUhD+TdddarFyNcI6FJdWIbzhdb5jPDugF
         WjRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=L/EzOnc1Va79uqOtH+3YF0kuPaNKjK652JL3cOUVtgg=;
        b=OeXrNYX6OmDJ+t0VCn4bklXoTtcRBVB3y5reRK5r59kq3iPQZZvK6uORl0iBsIYxaa
         nwndwR6lgwGL7/FFJr/ePNF60Z0BxuMQTtdZNUELAYK+bjGsK4Eh23+aVBfboJq9hLVh
         ywYNMx1XU7FMDfovoumsfq30O6Ia2ErYFUHhzatr1I6ZMq+VoKbvcV0eGA/PZP1GiPmj
         B4ZZhi/zY1cObpFDumXYUxfJp1WaM2Jz/a3jwmPGX0eWl3T+xk5W5LHoOHaJXU08p72x
         gS3Q18uQCmNVN/i9gxiutgy4Y/MDjZfS5WWpz5aZWxB54qQkpXKVs6jZR3MvWwoaerMW
         w0bA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=cxk5RPsYov7N2bo2s7CvyW9HDjku8RCvzkjwO+pdSyIAWbE5ndbTyCeBxYxxHue+5F
         QOv66+fV5jgxKMfmT0G5PdL5Omb1GmVjoHfyVlR1MvDCRmlR0ELZ4gVRz1REhhzv6FRA
         jKghTboFkgReO88EfAk5GyQnQSiZYpB0H/ZGMpoRmYUDEjQLNgZr8dR2F/IllpPhm0fa
         tVFJEH2lV0Ds2N4dtWlBi9KbYORi1RlALMSFS8UUhkGq5ctUDvFC8QLTpdPWpLRHkUhV
         1YzifoltROHheH4hH6PWEXplX9V3bJOW3z2WpYSvj9xj9dr12j2orc4+Q9HhvbKx9o+M
         bvRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=Y3Sjee7QcFYbYpGNsC3949IQzBoiq4puSbxpKcpGdqldS4MAPC/v6tDBIqj8ZxDZ86
         2KcJuCN7feEMdzMvtpY2lS7g2gN5HE2eCUx7CPReJz4qW3h6J4O9WNR5atCj74ohG1xW
         mDPacH24H5pfQlwNqoBS9/JhrrCSPyfv7aWtp0bR7BOK0sRSqcoYiXgei+RDHMR8tb2N
         cB4pOp2W6CRMTHfyFmVKV3iRiQAeHf7OK4BZiXLZTIj48QqVr2NYqHkicdAcd0hQCajQ
         PxLT1BJrWA6zMPjqrRmHPE/SEY1ujTXEB04QAg0UWEDOAe9S0uMG5tpoMSpY/YiENq+P
         XDkA==
X-Forwarded-Encrypted: i=1; AL+hErHvXz8w9ux5/CRtemV6bV9K25IF/tyzrxMokl57lZLH/3HgqR8LKZOP+GByUVUSpPyZ4onn6a3NwP3lbw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFd/svM/+di0vVHdb8pMqz3a9rzM7LCfFrDNjTFbtj4gPG226u7
	G/ktmHaGc1zC8pJCHpcg09443qyn0dcp+gYhVvAjb0h5N9djRfRdSyndjNL9Y/BfgebPSkNeFV0
	SzpElNn5Hpch7Uh0sXi3n/O9byYDyFUdAbZAFbehHNuOivQh1xUjSilYQofxUF3MMVat+SUHeCp
	9kigTDQ/tgVLx64ALSNvfbACtb30Ulpi3W9NZIKOnB
X-Gm-Gg: AZFdTZcOW+fy8EM7l7sz5ntA2gE4mLpw9pfJO+dVvMALRdqzmnCHfMCQnnixkiQmxUj
	Olkg0BOACURJQRLffQrYO/kgkiVDUKy/PWQYQkhDjzTcs8WzYNzKn9s8MQaSipTcc0D8Jh7Aq6O
	HiKKRMOaQVI975k1dpnncgNWSWibQDlYSBwG0C2xMp4kaS/PTa3vVrh21ua2t4RDlYpOHl
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132124a91.43.1798558521461;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-ORIG-GUID: 34Kgy3abFG6gdhNQLV-ArNIrnzaTT7E3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX7QWZ5QGTVnFA
 uaxTtRwU/KevCYbq0TmVw51qdcOJa+6yZo1aLXpaAAciZ1CSmawIQnc7VJJM1VfEqQPWNOH/l+F
 rh8pmKA+4LcyuJXk+qrjAF3AT1iaPymRCRRgOpeOFLChzYQUNEX3q6sv1Po8FLTaXMqQRFy9OqT
 F1aaSsuDPNYN+YPo4ZFXquk0l3peY/y6GcvecWerNHMvYu1dFQJq3/qAPKyhCGEW9dsl8tZhwVj
 MYS8D/qHAs6JJ9oAyBC9oG7y7ZAoaFowVqFA2LEPEdkvgCUq6edtqcFqj8TTOHh4LM7HgOuG2Ps
 A6qUhVXq1l2UM/BNEvaWCM4t+UOfeu7HaUPUrXSS5mu44ADfWQFDNnp3petb9byspcQajUuex9o
 1syFPKwXlu5tJAuYRqulX+KTMKmqE9Fgc5t9iXjTGsjAzuPV/2pbPXz+1ef37Lf6keN7ywMrBH4
 SRTlNFU1SUMkmmtmBOQ==
X-Proofpoint-GUID: 34Kgy3abFG6gdhNQLV-ArNIrnzaTT7E3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX6mO6Ub6WVD6C
 MpZGvOqjbb+nUII63g3XpXJbAntl90h74vyIygrJS+Ety4VyIKkXPMoRICI0zF31pQEE+Rj6lqN
 ouRovyVESIwOtu8/RjGj2Ip+XjxirgE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
