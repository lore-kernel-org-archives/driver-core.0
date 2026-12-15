Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347938;
	b=fyfx66IYhvmbt+zGU5iupWs2KJdr22KydZ4YcNp3e/1i1XECYAU2YwlRP9OdhOfCl1xc
	 Ez8cGWEX9rJUbqCeIggDDwLNo0dotQH8Ahr+D+gqiLNp05Yogk5JtWBEHD9+2LeeIn2Qp
	 BRQiDb+o/xQF4AE8PDoLmfFKMv7wGwiYUrc6yBRbfhbbgldHdc814ohUOv+fVE8t4h/PA
	 KDUnqB1x7tyM203WDq/APWjNDc95hriyruuvAKOfadVhIZFxOnOOUDmB6dhlGdhU9z9y2
	 xilfDNpST9KZCE4OXS9kxgiBf4TDthHANTE5UZSdVHFbZ/XNivRhsd/CGIpabARu7Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
	b=nUnamibMY94fRV0mV5qQTkVJsj5y9z0yUVCpVOqXwTMAbykiFKOthvJEof9tcItgPykE
	 azqKZE5G4Z9DgqbqggDOj5kYhWMv6S2yaakVetbyZhEzQnl/qi2KvW2SgYyUvhvTSSlwG
	 y2Ch+AYl50bJgXjDFBJF9XzPx0N2BqRUhlX6Pbfmq6+R3rD9PbZlCR2hzkt2E26CQy+QY
	 auDJpVmclSMcYVcy9enCAMSpMlJGam1jabSPuyZFIOwhxLsnZ/oYdRz0dxtubb0dpyfWN
	 pZg4O4d1qSXtPmvrhyru98cQ48FyvGHSC4RqyYWgrcwXSHCh6Vi2jlLq1h5rtNc3NlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLbQ9iS8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B80606A32F
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 15:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLbQ9iS8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1S6r351306
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 15:18:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=; b=hKgfaLoo5IVdyRLq
	TxmQie1b/kSWLj+SNgvLFVUNl90QnxEyRG5dGBSh8dMhbbXhBIsERWrS07lgXpRc
	jBNl8Mc6lzLuvLLl429RjI13zSZHxl2tRLrKkGqWUt3tROWp4fENGMRhAMU3GIaw
	2uCs1Op4Ksepf6G0Mnm2bSycqHe3ksWF/vE99EZdLS3qMlNgUVcUdZkM8NQ7VHvI
	MzbD1EQYvIJsdOaUEkif06ZvtB35L15Z1gZoPwlcT2nfCqb5P2rXpP/zOevldYaK
	f8vdvEz4s6vH7s87e6+u9ALijomewlP5ouT7RgpdcSpWOtwhoZvmDxIdtkGEJFi2
	dRqb0g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv2t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 15:18:56 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so9694945ad.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347936; cv=none;
        d=google.com; s=arc-20260327;
        b=KvPSw4p7hCEtXEmY0eryw6cWulFCX1gP+fJFTCI7xfSpi7XtOzOiIyvDFsGa0Fz8dc
         jpdIhmGInIaQ3QU5e+no0jeZoU6Z9bEnxqLFEvbmcWWk4gofH0lyEwF+TnOp2+WhptTM
         3D3M4C0Kja9IfwU4TgivOd5BFXN3pWZGzOO9yrqwNFzYICvs60dX1hAMTV/PwbufYjTi
         ATVSUiudW444J7EaDtZAUpaVUhztTOmCfrJbi7Qzs4ByrUT0IjRz4QKcKsK4U7hlb2J3
         Xv1iqpKq45pVnWMFzPMVP4QtMXYHzxx91x/mDWLr6xoW5zEX48IAcWW0TUFJxubZG9mJ
         wIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        fh=wblaQmptSekk1mkfbxG7qx7/mMfwa/1RsWBii5p+qe0=;
        b=Yfm55kdk6GH2FxUcCz8o0CPlJDvMetgpZWphCRda5QpJwgDx6qYmHWn0sGzVYNQvZf
         pPAmZQPVDQ1Zo9DKJPjQHMEcavL4v62Fc5DDlzC/h5ZJOYQr02VcJts9cHEW1HiJX7g7
         3gy9yKl47tePByZEtmCmWZpMOHehBuFPGxPGzvFX4rDeomKu3MKcLnDfaFdft8RGwayI
         oRoX/EIR2LQdpY27NOhYxjghelBOoB7evuTZ3dJ0WLfSgLg5okfRE8WSCkuiTnBGxNYO
         dSX7PisjWLQ/OffDY1L+vz4LHVCxcnTFU3OjJyMCZgijdrZDSglywSFuCpVCdjsJZzHJ
         KO9w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347936; x=1797952736; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=hLbQ9iS8PtIQ8qo8rWV7k1MNz2OocNrlU5HW5eZYHi4D9qowjI47fDEU0HV0wopfYV
         NIPi8nJgtNdeoAi5uWhB2temY8OCpZnSOruLLMfKFTTqJQ4R8m05xH5M0fY43Yp56PxQ
         BV8HTz/o/KCpGpXMhCzECajCYDPHyFG2+lDROj1JABQ9ce3bmjTKX6jQMh+H4PR6/jiL
         cP715B8n/pTzX/w9v3k3TdYSUsinUVGG/F+8Ji6588PJrC5FALC4RH3uJA/R3HUGMccA
         7R1HM+pE+5xdUSAD9uNdjDzJeUZ9qTeiR3PSIxE/QWbaef3MVFdXBKBFYSOfdKP0DJZ8
         lQOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347936; x=1797952736;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=wPIKWlmveeTIqngSiRm/bYQ/q+Vy3Re896Dv9/N4KAXM+XkU4rhp1FQO2VLmieJCfp
         Ws9/zPHAsDxcehRMW22bM4EW4hJAveAvWDnFyAOPJRZ0Sgxo7PFaRADPDFPVKXiV/5zR
         HGc1QBLaKsknALFcb6SU3kNTqZns3T0gmCfIhT1PJdBKhZpZRTtFPc5NoOXKN8M8ov7S
         rad/6Cf6O2REpSMpppyIXxUgkUBT7sVP9tr/1ftsiYqhh2pUdZhFlzxO/HzIF8CvF00I
         bH+eNngzOeouXnRSDondM7URcmWS5T6BhvN+Nn+Ur3WghaMw05a278pDZGSpzlCXRxtp
         hTcQ==
X-Forwarded-Encrypted: i=1; AL+hErGLjdxjASJTU5xH5TAiykHcYoJQmDdXXOUvIS6YJMkSeRPxrOid5TwR7AI9S1gZxmAAA2ul24ennqCqcw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGLjBXj5ZvUl9xv0WHsDzvqfHNunljwYfugXZuF2DnBQpkRRZD+
	gNLdKrhKl3+9YXp+6BplE7UQU6fdyydzv9KGJ1kMV+WIrqeBHhXrooYgyedS2EW0ijg4wwTmx/d
	2vys3WwQm24HFs2oUtOqURN4fTF/kdeFE3TI9quJvDP+pey9/STwqYx3eIFzQk7BhHJnsk3exbG
	CDJu7ufooxjDs4bAPJySFo8XbBPR2PWxnYxAdYHtUo
X-Gm-Gg: AZFdTZf1imoGbibT8jbZhjJ+SbkEw11SyvlDtzIXezyrQGWbnuAkvuzOkOkGdmYjVAT
	QhXWBo0QCVzizmfNOa2RgSe4uTkx8XT0BtMKUyJxRAwmdAYuU2sN08Dkb71dkv9yh0AKSCCZfw3
	lSkzCd36t/heA0EfSTLcilAzN1F78fJ45wcK+QvwJ9eVmpRNbv8RhM3/OMfo9OaVp4J8YH
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id d9443c01a7336-2f504185612mr18568095ad.39.1797347935982;
        Tue, 15 Dec 2026 07:18:55 -0800 (PST)
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id
 d9443c01a7336-2f504185612mr18567805ad.39.1797347935477; Tue, 15 Dec 2026
 07:18:55 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org> <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
In-Reply-To: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:44 +0100
X-Gm-Features: Aa3M54rpLlEwjuD0ejdHQZevmy2g12ZnSRqdr2uIbw83f9tq67K8lr2garSFHLs
Message-ID: <CAPx+jO_7smv3KDsSR4GmpgJYC6cOsWdekasTc7WyCfphWTaDyw@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Ulf Hansson <ulf.hansson@linaro.org>, Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Peng Fan <peng.fan@oss.nxp.com>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Thierry Reding <thierry.reding@gmail.com>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9ExDK2HEAHJm
 hPWMo0SWQfrrPDbJ2irrNnUV11dtcrXBY0qnJJmxelb7HptKd+Z5cz2nkbjPTH1O6mX7Wq/kfzU
 HrEVgAJvyi8sstez8RZ8bFPzSvt7a3c=
X-Proofpoint-ORIG-GUID: fsXTKOVpXtVN5yBieMhkh7dUN0wofKIO
X-Proofpoint-GUID: fsXTKOVpXtVN5yBieMhkh7dUN0wofKIO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyhUssanE1pPi
 Gn213UIlSKgDs3Ym5abhTg7ma4o56tLSRPkQfHEROKzp0vl/9wDcsa9gzqu13RXbF0MSScjQw+o
 DE+DQQJwnhu+M/Yl9IHOkAKj+GRdfwaoMX2qk5bGnf8Fe5nKf+5H3ngQNN93sR74CulZm1Ryf8/
 Hv3vUgBo1DH7tTSVEinMIL/c2WiZyNJsjlJWN7sfZyk1EKHNlLiLQhYBovYryCbleFw41ffwYlO
 TymwAI+Jb9I/qaRX15Xxg+zQAwhQlnfRLuZ1xR+1UaB2Ao6EhloPiine0rlfujJV1+QHfxp7eBM
 BZJhwyfIDf9FomrHmVhKcCxAm8tsBMh3GZBZbv5iOeB6W3qDX7bBsZB/FUOAZ0j8mTI43htHsgR
 24QdHze6x8Nlm1j8YkNGYu4JHPmr4Qs4wyWR2pYSSakMo6XY/BbsBK8jewDWrPQ7zVMmADz93WS
 rkj7Y7krcbBttdMmPcA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215a60 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tBb2bbeoAAAA:8
 a=KKAkSRfTAAAA:8 a=Snfm8Cy19WiAfHaAaqgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=Oj-tNtZlA1e06AYgeCfH:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Ulf,
>
> On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> > Changes in v3:
> >         - Dropped tested-by tags from Geert, due to changes in patch2.
>
> FTR, I had this series in my local tree for the last half year, so
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Unforunuately I have to drop it, as it conflicts with
> "[PATCH 1/2] driver core: Fix race between sync_list flush and driver cle=
anup"
> https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.=
com

Np, I am planning to submit a new version when we get 7.5-rc1. I will
keep you posted!

[...]

Kind regards
Uffe
