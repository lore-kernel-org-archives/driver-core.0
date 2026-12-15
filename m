Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327656;
	b=CWpHPsFYusuw/ydy5/rmreY5aaY3OXZJo3bMq2rUeKcSLweRCnNi+B0oiQrKoaH5dYwR
	 vG54HJoFRYEwf8tUh+daPUoyJMxtopJ89g4qMtRzybFI9LLICOpBi3wdWcfS0uwQ534iW
	 ZQyUvnE+7nf3tCBbfnlIN3NoN5m2R9+GrJFcljJBGvn6P3PGpH0n+vNpakPnZttq1+kkJ
	 OD7a5pUaTpc8vk0pIFE8JKfdz8BLAVzGU0aAiaxLs8XK2K1MvpkW3vK+EJVX+JJCAh5fL
	 mwsPOQkKcjX86d8o5c+ynYJ0GRLxLLIR1/zroFp24pGqlRP4OsIjoHmX8kOHjrneAug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
	b=sIstWPt4rhz03gC6Y8Ju9mpnGsdTfNfpBpgLb0+ll+uSDdMiGbfK2exQ37PrgcUv++7o
	 JoAScOBnXY2e5o9RyMAt4tgk7+qzqgjXvv5WeeUvS+ArO9Hwfh/rHnuD9UOR2CkRyRL5w
	 aPBPNyV2oNWpKx0M/YBp04N6m/Z7yYExJ5YcFhQNIFWOi/hWKn9GGM57AaBWScRKxJ9Lr
	 DiJLgYnyu9nnip4wZzEQzE200DL1G6N1sAKytCQ3u04bQFb13es5+8Z9HCgrx/fZoqWQo
	 pNdlaFx56AbqRc1tAtyjrZtUqKqUkapj8vkyQTP4K9lLM15ch08ayFAFFkizKEsGSqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHayfZFn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4X2ZqOz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37FE606A321
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHayfZFn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4X2ZqOz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9FDkP4125709
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 09:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=; b=QHayfZFnOBUxcqgo
	5xprwOl4aw35Ss34TuCj8+P2nHFBjtYcihvuNvlXMdHMkEcg+15b+EtUrHBREPSW
	aKqwyiW0UVaaYSR8vabwanJusqAesDh6IuZzYDuGD3i1ZvrytOEmoAr1Z/p4TGWY
	vDPWqYbdmi3Rxcg6X8SXyT3PYSadCKUpPMbPBtRsgbDfkwUqGYISBaJzSWGFyjqQ
	gc3ybRiXppdAoCTwVnHoKVGUHyE2RjUZlYmKoVQ2QQc9Z1C3W7+4Kn7dDYWMS27r
	gOuJLar+8AiVYjVujBY8z+YanJoAW0Hw2GReiKUzjWSFIZLxDnkAy1MilZPWrYWZ
	YRgsEA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1yq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 09:40:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9493e89d4f9so93195385a.2
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 01:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327654; cv=none;
        d=google.com; s=arc-20260327;
        b=ZfcaZN6d5NtexCBPxTRnil2WcFqohO8iEHYPjd6yp5EW+RxJWJwO2pozaf/O2iSYjc
         +K3m/mcDo5SbEn/J+cFWxfqdlAdel5OTAcBI9xop2AapJ96LuwelP0/CeBNaLSszzbv0
         1VIVqwieeU3ilRwGXVN4dOjW7EuLZX/tWMarJp59337/+Q6XnTriu3bvamR83n7do41e
         +ameJ0R5S0QRWyH5Zk+XkpJJOb46/3dUm7tcDpOcqmEe+WkwZKUwMZgwg18C8vjfl6hS
         +zmfHrNJhKWcG9nERJNmJHxpGcTVCcVBuTlGqVplXZjNv7TMlh93H65aeKR98mLBZWoR
         xsjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        fh=K9HFNdP0ZGI6I31VkaacL1qb1bfTNtluOxcZ06N7sxs=;
        b=YZ7TQsZnR55pcs0X1J9k8w/k4j1RFFEFO43qw+9T3cn1CYDGb/L9F2kHOzxyOTf2Mo
         xqBvHAKLN3N3v41eqODc53TQ0ceRY/FUW6ZijkTdiS7PbABp28gM+Hsr2SMXaXxMuc9Y
         KEyLAWEB73mzowcvPcxqOMPXjKDrC+VyMBzO1fIIZjMsY7COK0s08LAbjaciPTlLiJTv
         qnDIJjWsh/CDdPW9GLd+vtjxNvIMe48wQBELBEK1HvKLM7R8kkziVZlE3xKreXJYR2hS
         FKdyGBoLO9wIvoMkGHjyFP+ykgYf0s/ko/KBUMBKqL3+D60M2uPtu6ZB+6rwQgLJ2J8N
         BQWQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327654; x=1797932454; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        b=N4X2ZqOz1h43fh7T24N2jczEBecYqMcmulKSKL02BMYensWSYIo6sbH241orm7Xky/
         yqsgrt5JGJCHpfsxvHxOJesI4WLk5Jx9wZ7AZkutKT1wMjTx15j1plyVqNV0zDDPdqjn
         NL2P4f4Bts3o/CnaBelGTwu0YxId4W0pfu5sS+Tu9o8C8g9nTiYMpoqRE0klFYGmLKa+
         y9rG5pv030cLF65O1wxd1nndFE1F2S9TszOVSidWY8xhRY64ReX/kcjh8rUgZOmgauO0
         qqqDviTXpFYOmkDz2Swc7qIkZz5S5RW5q4P3s2L1wC1QWDNYBekyJ7uF6cuqznJFBcy/
         +yVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327654; x=1797932454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        b=0a/Lnc5qRwfidCK7rW5IlywQbyeZ/fgHk1bqLeQxHKS+6pbKHRICCLiPo1cCqPAVrn
         ybwgQRc1scJL9Xlwcn6rAl2RLwrolpc+AJq8nQZ0D9PMCEcao9aVmshjvQof63nJpehn
         YpiDRLkCREEEnBEy0zIb1PPgZhrYu88xe9K3+fX+s0JLXid21gbRYbSrismkBLxOGWCc
         S3jv4IR7pBvqWukfaP4N3SKJiO+mE8XKumDQDCKqXLj7gTtq+JYWEaXQBIOp3c7ZQE9I
         wmjrws8Icde+RsLmXQ1/lSLxbgTvgFIzBJUDzxow1M3eKgWJbjK3bg9juweqDpyHz5qr
         poBQ==
X-Forwarded-Encrypted: i=1; AL+hErEt7YqkY+a+tOzDQ/QRQQT91gpQtyISxHoCEvz3DBbDOBY/lzZW7mvlEqBgAByybw/KiKNg3qTIfZtduQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+pqhUChLf6GZpnaKrMxA7aUf62iE6PbkKfA3eBbryxQPTnF6CK
	kN5WTTz/PEBErpvR5LYKdz7Of6m9dNVYKd5QUEDwpw9yr0pmnUWaUiihX1yJA5lDdAQbOmsFCSG
	obC2rCJwWcJOy1N2uKo9YVhvb4SJ8la21tPWqODNZw9yG+wN7ZGKs42Jqo39MwLUk7vatJ6Lt+i
	DqiAwtV249BFSrnRhlyWk08FuvGdiQJ0z+l3hyKKso
X-Gm-Gg: AZFdTZdivOgrZIe6VjLp2ih4S0ff2AJS836fRiVRO7/QeM/i2bTE/zbW4UsVluNGsBk
	g2/E1Q1S8RP7xbghdN+67J28loOr/w1TDPHuB2rwqgktg+2P//7n1QIGKpBBlsjxQgK7zXTeUoe
	dGXX/zHq0o0Yx5z8/X7l9yCBfAzpbfxKMe/W1G4V980ssEHPKXiObWALAChFxZJzIdjb0oRKJ8L
	4jqHFn8K5MtcjFC2a3x5aYjrTPHv4vpOV5tlB73NRTLfA5SVDEPNuycloncq2KOr4BFDo+dSU7X
	E89dp5RIRE/XTu1wIPWG5QWfWPCmZNwWg0V2j1M=
X-Received: by 2002:a05:620a:700d:b0:94c:9f1b:829e with SMTP id af79cd13be357-94c9f1b89a9mr680686585a.4.1797327654145;
        Tue, 15 Dec 2026 01:40:54 -0800 (PST)
X-Received: by 2002:a05:620a:700d:b0:94c:9f1b:829e with SMTP id
 af79cd13be357-94c9f1b89a9mr680683785a.4.1797327653623; Tue, 15 Dec 2026
 01:40:53 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com> <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
In-Reply-To: <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:40:42 +0100
X-Gm-Features: Aa3M54qZyZZH6IMSYmMgpuQOsUidae8ESDpx6HC2Bw02kIvHFZ40nVhnnHipaDk
Message-ID: <CAFEp6-09MMQYG3EY=8mhDv4Z1uFwNRQ_Bvpp7==XqoShUHHyfg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] PM: clk: Release clocks across runtime suspend
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: rafael@kernel.org, pavel@kernel.org, lenb@kernel.org,
        gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org,
        linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, nihal.gupta@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210b27 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8 a=_Tc5YG0JWsqvjDyoAAgA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: y27nZSZmNtmCMsdnnLktzgccw6WHOEZ6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX3yBaJk2vvy8k
 F7I3iQnJ+5JpVQouguO8DbSXuDaK5JyZbSygRBnVpftbeYIRcukV75YpV8LeALbPpfZL62gtYmv
 /mnoSidsE06EHMwAgQVGd3Yil2upEBjnBj1Tj3uZsgpCjwPOQ6hkhglNBEPUbvBU0uhdef36Q8M
 8GYe0TLVHsbO9pmCAvVFBrsgq70qZQKPPZC016y2Chs7840uc4drqqWdvsYoXgak0Kooo6ksXIR
 uiYdv2h/A5vX45vfZJjI1PAftAazsitBb0eXnFd29UPPY0kVvHiTIBw9iu8EwlAfcPD2lbQMrSG
 yi/7WBTVwvAMhxjDT/Q3Ze8CKppSq3RmEdzqvwz8vVW4Y0jKredGWTWw2eWVF1jXyPM18n0piLt
 vciuwjH4Rx5j+9OikOb/BvgJDn8AJgDyF3WUaPuEIiwepX+BUiTs94NV9YjwerF9KqnKGle3qqw
 yjNPNJX2T1kvXZptLWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/XCwuzxdyauN
 f447egsUcczDkReU7Yk8hrruNeqBE9RkzA5IWwTRUrD4k+co07Kygh5k+FfjyfCIy2s3O/hSsVf
 ZW1VteBlFU/RSO6IOwlT0T13qAunb4M=
X-Proofpoint-ORIG-GUID: y27nZSZmNtmCMsdnnLktzgccw6WHOEZ6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On Mon, Dec 14, 2026 at 8:25=E2=80=AFPM Lorenzo Golluscio
<gollusciolorenzo@gmail.com> wrote:
>
> Hi Loic,
>
> I tested both patches on a OnePlus Pad 3 (SM8750) with CAMSS using
> pm_clk.
>
> I toggled power/control between on and auto eight times. The prepare
> and enable counts for cpas_fast_ahb, cpas_ahb and gcc_axi_hf went
> to 1 on resume and back to 0 on suspend each time.
>
> I also ran three s2idle cycles with RTC wakeups. I sampled those
> three clocks and bi_tcxo at CPU idle entry and exit during each cycle.
> All four were unprepared at every sample.
>
> Tested-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Thanks for testing this Lorenzo!

Regards,
Loic
