Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436258;
	b=tWfvkplylNX6utU0bU0S9nZP8FvJW4P2BhXvbww9wGq2nUXWriLioMmYJGSf0oXj6yGV
	 pQuZ7SN9HlDREqKAUGNNHd685HNg8Q/SlxwHlVKt7VWaebZMSAbbdKUli3UQgO1kFLt7w
	 QTdz4o3eImJ8FwcxHMw5b25cYv1hCGoQSfoJcHLsYcMK1+iFcyKCfmrLYhqfGJvS+8AmL
	 G+JhDINyxmjOyg+ukX1F68E+HcGBCMgBX7nKtMnWX+6+c3WDwH1owpxM3Ktihaqn8zdpN
	 NaY7xs4ykvm0sEuzIwqud0lVuGdviXuMaXr+hN/hQ6mkr0PDq+TNbTohIBox/F9TWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
	b=Mz+vI6i4KKQUMG0vqXNxorohn27jLXQGG5kVwQJQQk3m+lbNOhKaqqlu5tqo2yiAbaES
	 Fk/mBKU4aReYFwFwb0xJ7liVrERVlWBt0doGX5OjStPmSvsahuWgeNuQck0J1r2NFuHxh
	 RWX8lBTk7Mu6YOvyJjs2FUQIhwH9aCdO0wSYf8exqx54s1w9TPHckm2w28Z7gQf938gdC
	 4jDs8hD/g6AHb49rCdW98zewbCRbypG6h0MNaUI87nRY1JXg0tVZGeTdFSj8Si08kuyTQ
	 AB86Q+kb+ED2U+9U66EiXHw87W3YwjqLcannUlGIz8RtcL823mjfWgGcfwYotmcrQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vn7vTc89;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF9D606A32D
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 15:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF9D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vn7vTc89
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLLE258930
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 15:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=; b=CXdOma1KJnLHfxuC
	paXroRTLU+ZL68qccG4xjT87nZshZlNPGuSdbpH/aWMy43GTzZF9/DluaxkBvSi/
	mrIP6HGSwpkfViiPTjukY03sZH+jIqgfJN2vFjfwIgAv2/Dc5WTKCRisOwyGzPrd
	/WqSmfvlBZnN932Ptqh7eshHw4bKWYKM6oeKoXQFV1N+WuE3FjqSPt6RP6ELpTpr
	vgIMT8u/9KFbGdviLX0Pxd62tWVtT+E2S072454kM4jUeBkiQVZsG8woWDIxk7PT
	V7X+kHzDge506vw4k1QtHxL4Aaj17xGFExtBog7/nUyxAb29rFjd3bbZcT1PezLS
	bE6uNQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hgkv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 15:50:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so183294e0c.0
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 07:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436255; x=1798041055; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=Vn7vTc89EoKE7MYjkBt+qh6Wl7dB9hyAeqwHj+idrEdB59uv9/HFwVW04GV6eDGOSD
         frAZNeLFQ37VtqxYKN9ueprK+duo8+dST5/ipJ/k9miv3mgtAymU28Pvem4ByvpjcM4O
         ASxQ9JG79Rm/qKZWB+Ef8eCxWbwTZ4b+a1v+pkj9BLUYTNbR7DI9rgtrwyAYwMY2ACXz
         wfrQqWAgcvw6Ys3zJrZVzS0I+l3lm18Rh6NJpmICSbJXIB3P65eSPLb+gyFkUUZHtb1b
         BlR3VDxCjUOGUyj4ADCYXYyglw/O/HSBAO4dIkCwnNZwPjOVvcsDug895k0ggO3ELnNo
         7bHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436255; x=1798041055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=c+4taW6bHCXiCYxbR/0P9FSCz7vdgvH17uEfWBh49aM9A06lgTx7VEE5g6RsN/SKkf
         RIk3upTzjlYxKpdJZ+0rzdtgGbFTZuiJo0S6ySVqiowPhUJIT46bMSCiErzsONC7F/EE
         EAeopQWLZt7lNBmqtJmdyRAlYe1klj77aj8zICsHYiHDBulw+YPA1V/vkX0huHvxTkTF
         ofI9+0NaBF6HhXxWvRwknWSMHpiOFifO/wqQ3bzdcBMTHARLGXKLO9X2Kr380qvn7tPH
         2cPfmFo5kv/Cc1C0LJXYMdr5KSHILOE2W4ueuKgE0BBqYeDjQ8jKI1K49mxMG9rtHjwm
         mV+g==
X-Forwarded-Encrypted: i=1; AL+hErEB7dxB3I1zxwf54SrK2amfwnjMsWWc2d8D+XSEpwqnLthNRj0FPrz+JRFDhgM0EoxIGl0d7USKlwhc0w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZ27oSzXZ0Nc5jDUWDWwStPMDMTK1ut9VYAP1cBZ+8Kmd+sa+7
	Uh4maHQM/z07p2jcrwBpovlzjpTaa0WD4B//ad8tTPfFNpROFWVBszcIFnprUjy0QYgDxXj20ex
	gAzMcSDI6JRxw/qTtsvrkvoYXIgXEbz1d+YdeTLIUqfgi2ovFKZFp1AwfzLRCjYIyZQ==
X-Gm-Gg: AZFdTZfJzOFeE3DVFsl6NGl6i6nYzpfNuj3xfU1xYbEqNyfNha52js5PedyqQ1SnHWe
	jIiPwuXFoMFeiIkblPgxfSYAR0Q0x+/bWv1uDwp7CcrchTKPB/GBsMNTLEZi3dKAhMQSuH/rPtC
	s6O9mD2W7gdbqSAH4XYIkDiQ04JTXY/Olc46pHzxcZw0r3aHtBVi9EMfu54zdGOHYL/zZdcnWCD
	BUz/LbO27IDRfdLUEeGkD/1Ycdqz372H4PS5ej5ceBYghOvnEjXp2Vj7Uo2kww1pSTh9kprQPDn
	184Nz0TT/WrAZeSAulMRVXDbnXSBkq9bFGtJ9eZ8maP5RwfHqVO1iinF3E7Uq19I/of6Pn1iPuu
	r5aFxySgnHQ3gPi2ORgEOc0AHJdUtgVUmNolFK2LLFNHgmvuLElldcXR3j+SOjBUQnGLXPseIZo
	2VuNefAQ==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702660e0c.5.1797436255159;
        Wed, 16 Dec 2026 07:50:55 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702620e0c.5.1797436254585;
        Wed, 16 Dec 2026 07:50:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm92471266b.9.2026.12.16.07.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:50:53 -0800 (PST)
Message-ID: <95b99275-e63f-4bcc-9e40-c8680caf16f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:50:50 +0100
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
Subject: Re: [PATCH RFC 2/2] remoteproc: qcom: pas: Unbind the remote
 processors across hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
 <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: T9saXtMHAIJ-fVtCIngVY_3OXMMhlPKy
X-Proofpoint-GUID: T9saXtMHAIJ-fVtCIngVY_3OXMMhlPKy
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22b360 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=-6JnGd8Gj8usJDHp5KEA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX8hyRK6uVgkYU
 khsqTa8qXNakTg/pcOnUcI99tFMCYB0HKj0uNz0iZ9/cQDtV23xvPtd38DOhi7pM6gz7ooCs0Bg
 SLMce5AGTK5KnMPPTyYiFgNsqyo9CWo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX+v59B6pfmVIK
 N4bIdHWMk4jng/puPE2unrF3tXgd49ywPfNEAgtkJR3nIwZ3OcmjBWTe9wDZJS5uolh9R5lEif6
 4k4U4+l80p9v+xgTDqod0eW/O0qbRAGJriuhgb8iaPRl8Q4z4tLM0HS+Nkg/uYnWI51IxVHGFk2
 63TCoMBdJRu+8o9nPFgUviDoHotg/W4tUTRlltxRG48w325vNJmOJox7MPxS2Hof9tFQTmp46zj
 dp3uAXTNo90PamWGW2SgPDFI467osE++7SpcUXek5tf07PfrTJc/qQDOraQLq5kv0ecCFZHYLbd
 4BJx6HR5iMj2dPlqPi7JKuCZHeziPp2czVq/iKlJPNjHVUYOrIM5hUrKlFzEE04ZK4XZvSPrE88
 4xay0ipu3R/nHOT43zwqX2KgnFS57ZrfPbB+rzeFXtDAvbLvOFa/KGlAHJdKu6QEOPA87RqfaLL
 pmka0UwLnPo3zqNu+BQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/7/26 5:17 PM, Abel Vesa wrote:
> A hibernation image is restored after a power cycle, by a kernel that
> may have started or attached to the remote processors itself. Neither
> the processors nor the shared memory, smp2p and GLINK state they use
> match what the image remembers, so the restored kernel cannot talk to
> them, and cannot stop them either:
> 
>   qcom_q6v5_pas d00000.remoteproc: fatal error received: xport_smem.c:709:Assertion 0 failed
> 
> Make sure a hibernation image holds no session with a remote processor.
> Before the image is created, and before the kernel that loads an image
> jumps into it, unbind the remote processors. The ones we attached to
> are detached from by the remove callback rather than stopped, once the
> devices depending on them are unbound, so that they keep running. Once
> the restored kernel runs again, or if the hibernation or restore fails,
> bind them again.
> 
> If a remote processor cannot be detached from, or the devices to bind
> again cannot be remembered, give up on the hibernation. A remote
> processor that probes while the others are unbound is not bound, it is
> probed again once the hibernation is over.
> 
> Unbinding rather than just stopping them matters for the devices that
> depend on what a remote processor provides. fw_devlink makes the
> remote processor the supplier of the consumers of nodes below it, like
> the LPASS macros using the clocks of the ADSP, as those nodes only get
> devices once the remote processor runs. Stopping the ADSP alone takes
> those clocks away from under the macros and resets the machine, while
> unbinding it unbinds the macros first and probes them again once it is
> bound again.
> 
> The kernel that loads the image must not have attached to a remote
> processor that it cannot restart, as that processor will not accept a
> new GLINK session afterwards. For the same reason, a hibernation that
> is given up on after the remote processors were unbound leaves such a
> processor unusable until the next boot.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

The idea seems good, but as Sashiko points out this implementation
is a bit wobbly.. 

I'm wondering if we could """"simply"""" use PM ops here?

Konrad
