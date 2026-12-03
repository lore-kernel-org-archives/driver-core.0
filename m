Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299733;
	b=ID48h1t6Q0BF9ISim0UQJF3ENC2jN+4D8j5RssQXUDHjHIw6aem16ClBOXPOABidvMNo
	 oIID/l/QLlSc7qVqpejhFELQCHSTzr5Sr9C01QMTVoJibQ2XzawkaZHJUjnU3c2RKUoJ4
	 CFNVcUKCnaGj3XDbK6WXoX+CXWnpWwCtFK5U4gb8MJFrh/dpP6Y8LPHck4+gfLEwn/lNk
	 t8kxN9r7FCfWAUSXP+AioiIhyHLxQ254Cmem1nWwiFytvsBGdfXNYf0eGnwF/UrifhZSw
	 GI38CZj+zrtpa+Lbo0zEMDYWetyqeig6xY+7wBDRM9N3ZfnXnV2PTNXeZrLMPzOSwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
	b=2gcPqT9Ev+XmT2XuWNbGTUJo5Qt+m3nxwduGKcM8idNVRQJ12YroxQ7T8+zj4K8pdYH0
	 AFWstTT4T/pv+3XrrBdm+ou+Gp0CUgaPTnSFTvmyuFpKhyCaY7RIA+Nit2Shv7GhP7vsr
	 PX9UkVSPwKVEjMY0HkOHPVAJh8DEQEPJl3U+XTE4i675IOdN0ThgDw28k6GLCRnLLDrsq
	 BNLvmQP4mCzD81qbIxr6BzF9E5YaPrnv98lOznJNn9PJh6syEIpYTyABtzh3QsFU0RAR/
	 lBbDknpKOdkz+Cba7OWVNn/TGeN+wNtsTXzpo5/AL7eeT9pEYjfE3rGlZtCDot77PnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8PCb4aI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70658606AA76
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 12:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70658606AA76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8PCb4aI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRw03073051
	for <driver-core@lists.linux.dev>; Thu, 3 Dec 2026 12:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=; b=GUCQER6smnjFmHPj
	uCuicqqoXFJGJXHXu+P1AyxjWPZeet9edamoUkLmt4SsbQ7j9l4UUTg0JiNQ6eA1
	X9JwktTOZa1NDiQtl9kdOaJlqFiqRUj+J9SWmmKfHhRVCcaTyQXniICOW/XMJdS/
	H3GqLeaaEfIhhXf6xhrGJtlLTu1aSBlCdCoASZzlsnV5aSfuASFCfk6N7a18VYSH
	9hYaw5AO7TOK3Msbk0guF3qRXO8o6D6J1i9toTviOd4ZZTYF3gFkLp5Fqdj1s+4l
	pHPU8+wwEuf8npijgV8Bkw2PqcHkiurSp4HbsnY4cpDMct4nEUla1azFNHgEsXam
	0OKBIg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41c55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 12:08:52 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so888826e0c.1
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 04:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299732; x=1796904532; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=T8PCb4aIOvtUtLdLk+h+DXSoSq36/sBnXHgQaLzTlegAuLtd6OGnYCErCjb0NrjsEu
         OvcShht5r9L5TB/1R+5ddoXZeWgaECd2wXFpCT6gcXW7U6HGZXzFo05j2JNzlHgIBpyG
         q4QhsdjsBCa/rT3Y9H9kW5vERlZwqtcFrfrwoQjColARV+4oVuR9jXtDH+C4xebLDc99
         OvCR2EA5Ruj9bqqvu0J8OmmO/4/RbuUBNjLmzbKYW8fdN88NISEu0l6JVXX7f6fffD1k
         SzSiO9WFApWLq4YHTaW/D/75N8VTrRAVyzzxMboEujJXHck83id2S8TdbE7wIqSjmqC2
         nObg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299732; x=1796904532;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=Rx95gxtIC6WtMG2ducSp3iMkoYcHjQPmRj5Y0gCqKjq+3OerHu9mivYc8wsXCZXupZ
         EGufbjUm+6urdo5Wu3PS3bVZalYjE9/hQVNDvIEgVnCMhKkXFbHYD0z19Z5mu8SH7y7a
         NzMP0fP1h1Am57jC/wY4XCglO4tSvUSyEqyWpYk0rOxbk+AblYCg8y0moQjdM3YT921V
         m4nvaauIJk8SGzYl5+jOdobXqHcxeNdllM9llsFPE2IFTaDtJ1Nv1i/V2FTV3qgadjCb
         QaGKzaIlzHcR9ygmGGeY5n0xRGo4KGttFV5F60CY0RTHuE47Mvu69d6/VoqeyDf43qAi
         n4Hw==
X-Forwarded-Encrypted: i=1; AL+hErHE+t4G/17Hlaw9BYvGrISwA6MA4BeYPsJbr/+77tKitZwNeCW98ZDY2QDRe3zBrvw2WjVxDXQ5CZaBeg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9DgxB7pFCYN0AueWw6ucE6lDk4HS982V8SA/5vpxYthPuCEIK0
	PkgNtHpeyqQ9IMZHkkqNWKdsrSgoQDvHdrKE4nI+r3EvVAmIGe2p4V4+Ak7tgkesMJ9jjr/mv2w
	CE/q7guZSSUxYrm3NH1M15i83DTqLE4SqTASBNiYq3NkigKGhuevfAufMD8eBtOCa7g==
X-Gm-Gg: AZFdTZd8mqBWYlLe21zLjdjZvKRiyHsT859FsRDJNEBe6xv+tgEzmqLFxKnwCDwSVr7
	0KoXGLmowpVQoS3Fpyb6cdLVcn52vqGDmPKeBkgtd5re2XjI9HxV26v1EsmDVFFZspSL7Yzxa0V
	0jnjuebtypIKC2KOk3vr1yyjIqae0yQLpNeaf197BOcPI37Tkhy83RcBTFv3ZRABf3dXzYcaury
	ZjhcHZw62gECOSokMQ/Dq/zgAS7FQEOy/dhMGn3KMfA7wiHm3ruqKUs1HGlSVwz38ThSnv6vowT
	nQw50kaZ9rGQHaF873oGFOf8u71fuagEdl4RneqOVFwaAazcxghyoxHxMWhsemvBbxEJ7DTsqOE
	cb9CGrTd/IV2yvaN7a6NuzUQCgyvjTx7LE8nWRJTfTg0YVjdAb4SDXIzlTnqRovjBhxZPAQ==
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701575e0c.4.1796299731428;
        Thu, 03 Dec 2026 04:08:51 -0800 (PST)
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701535e0c.4.1796299730870;
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1468003866b.79.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Message-ID: <0b0cf9b3-4c6c-4b98-b62b-2c28072d8bdb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:08:46 +0100
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 05/16] pmdomain: core: Support subdomains without
 pstate propagation
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261014-topic-qc_clk_dvfs-v1-0-3041b788e9f7@oss.qualcomm.com>
 <20261014-topic-qc_clk_dvfs-v1-5-3041b788e9f7@oss.qualcomm.com>
 <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b115bd4 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMziP-9YtKDh5qupjgYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX6Kr9TTGa4Zhl
 LApejXfx3OwkXd5i883ifrwbDOdea55DCRK6QrJ6DYD/jqxj/NqLUGpRgujeqSKuR7v5C8D/UnK
 1+c5bXxC247GuvpoWfwyBTu4FYDPx28q33oPilkOZFBTc2k/WMxMnSJHy+sx1tNLsjhJCHAIPpd
 qIQgL+ztkTGXFiv64vAtJIWPldx7u3IfBEoNuKNubiKd5ovDDFpjY21diXa/7KHGuuOaAz+5Doa
 X7PZL6G+ORFGbpBbz6Kk70U1wdl2TbjoX8aba0vi3OMlB0yDu7i7EuE9nCotMJWtwjcTGqD2r/3
 eeXTwVkMACeyE56TqBbkcV/Sw5UxhZr1hPirVJu/tkLZ+30esa/4U4zy+1mwPdKP3gLep6MVYpn
 tFRAlb9ZKL4E0yx5yI4TZWuNtXl/Pbe2YR5L5zNHN6VYrl7uUhENf9IwpuGHbxaFzv4UbO+Hx9V
 r23lKx3J65Q6Q2ppCnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXwCighGxyjcDs
 zbwmQa/PB4Pb+2HEORBU+ctUDj01J2uLnUF8WnWaYRKRmNf7SkLBLfbW/8i1PcMUmVscvwUyviU
 /galtCPWj7IQs9QXjvzPVPR8Cc2JNBw=
X-Proofpoint-GUID: ycqDzMAS_6CGDEWbQ2SlBWsT0T36rM5k
X-Proofpoint-ORIG-GUID: ycqDzMAS_6CGDEWbQ2SlBWsT0T36rM5k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

On 11/12/26 3:28 PM, Ulf Hansson wrote:
> On Wed, Oct 14, 2026 at 2:21 PM Konrad Dybcio <konradybcio@kernel.org> wrote:
>>
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> A subdomain may need its parent to be powered on without requiring its
>> performance state to follow the child's. GenPD currently couples these
>> requirements, so increasing the child's performance state can also
>> raise the parent even when it only needs to remain on.
>>
>> Allow subdomain links to opt out of performance-state propagation while
>> preserving power ordering and active-child accounting.
> 
> I assume it's intentional to do this on a per subdomain link? A per
> genpd flag/bit is not going to be sufficient - or is it?

Right, we have the following topology:

--------          ----------
| PD_A |=========>| device |
--------          ----------
  |     -------------------------     ----------
  |_____| non-propagating child |===> | device |
        -------------------------     ----------

> That said, I guess we may need a corresponding DT property as well, at
> least at some point, right?

I would assume this would be handled in pmdomain provider drivers
as they carry platform specifics anyway

Konrad
