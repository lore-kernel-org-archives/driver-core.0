Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057733;
	b=4LdKsQCDxus6CvdOLambuG5xdLx9AXd11UV/La5wUTyxsT7RA6hyYQwLOKFcqH79s/Th
	 36W00XKDshtPe6B4LdRmmVN3pHheZN/aKpwTg49AeAhlSc4getFqcVjf8xWrOKo3hr+Jp
	 u2MgKNtyc7NW1sqdsDECbxtfHF7skgTKjJEu9Q/cApY87C6i4w0lC2DYwPNNFyEjF2u/Q
	 RADiimKEh6oPIosOcvajg8qO3wqM7f9x78Pe75fZRPOePcP9IsPDn5R9+HZ/EMHvFwPgO
	 Yq2Dqq9wiiWwQjsPGKzDxw5CeBDE6WoYmmVxERwY/AFksckcuFSfKX57Nd9SFjdVT+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
	b=a7HWA8s9Y0D1MhAw4iXLWYpmVUa6rmj/KALKibpk1HUyFLIJ6DqnkPnM+ThZz3qUv3OM
	 1ptEsrfv/q4zhF3cHIn3Cx49d+QJNfWQy1jTPz0xoQYmohQDhrjsV/1Ea7QNTHDyF92qR
	 dIEUExzhIYFS2T6fQk1L3F0JxtJPq2DAsg+Ec0p0tKkGn2k8G3mad6yYKJKBVplx47fq0
	 bTaqyooURAysQRnX3Ag0owuQQ9y9L05nYk1ftv/fgWx9XSc0rXiPnFgV1nUxXxKXZOR7I
	 SHm4KlAys8jl3KLIzdmiOiZDtw+aLcvgvLYKodp77+moKxWkcwYMZrP4Xbp5jzDdn9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Nl/P6u8c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGl3HfT5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099B2606A31C
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 16:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099B2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nl/P6u8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGl3HfT5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk4Eg3851863
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 16:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=; b=Nl/P6u8cStyOFfcX
	w91j2ca0R2NBtBAKxZM+WULBeALKCETAaYCt6AmNXtJiutLwSWUESI4d9xSF+H4k
	pae8Wwk/1yqoHL12PQFV2w+q3bKC3UgUY1fuUByvnLaXJXCg33rU5ETyp7JDVX/A
	zG5CW+1b678l/mEoQzvqbU2NSmVQZhE0j6VapeZ2hHSBNqNzvXb4Y6sJn33wk+V2
	Zw+E6dcOVOjtYKxwX/02xAkgBnxxDyS2nOo697Kz6lMG107ztFsBWDum9VIZ+57M
	J7biNO6TFSuUAJ1phtWVE754Xmxk3D3DeEJ6e/8BUClnKLvha4J+NK/bCxGDKxYy
	t1c1tQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpjscc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 16:55:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so9758471a91.2
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 08:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057731; cv=none;
        d=google.com; s=arc-20260327;
        b=JQcB3jCRdxU2JljITtnf5QkRJ9m/tM7O9kLiyV9sTKrJkH9dYotAW5mrDE7jESxSno
         n6PkYivu2NeDz6EWHmiqEI21rbkU0kroHWf+LCTlR1ikK0SnBpqI0A30sLvhqAcQarZO
         6IieU46idFzBisO2rzGWD8VjSssUWC4WOX4XQqB1dYlw8IN+q8L2vJSYvBhYgAIAF8ES
         micXVFMyqH5T7smw93xM4U3jLT/hgmF+8FM6Eh+Qg1Y5pFzgNUJypA9Z7SEGFIbx9BkG
         nBj1Q32OtbSgNPGv33Wyiw/sKJZRbVotJG7duzH+8pF47+keoNEHUoecP1TuhXqovIB5
         HXYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        fh=CMUc/H60a/XSiy2H0d24eMHmk059PgTqaRCqJw3cHd8=;
        b=n/6anNRlF1DJWSF4XxKPyXz+yt4kAdmKWHLkmcACD4/6mHrs7bjY9q4puMYSs1/pEx
         hrPi1K0Ixs9VMLXGiVa32WJwmjsTuZlTz+QrJKfCGJqr3bB+0VasbovSwsxD0o4wvogb
         ux/g7h2JIO0EkMpbh8+/y8zafh63pO8dumUHRCVDgI8VWfcj0ijD9MSaUANDaifKvP5S
         CUTh4LFcOxM3JRGIbCMPTYU1cvNr3n99XASAO/46oQg6HhvHmElX1Ogjf7wyce+6fuRf
         Dq3AQ40UYWQvqj/ktQxRBYPyCQnBEBY9HVdw7KL2iQ7tFBGcuQaCrOe3mLqY+VL0/MQR
         9DDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057731; x=1796662531; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        b=SGl3HfT5+eMExwhghjnNRAP0idJJEI7z/8pi8O8eyWd/degKJe1O+BT6FD+tUheBgp
         goU3ERBLetqrjaNigMbXpZmKvu3+0tvDqXg6MRIf5BAye0cUUlbDVkPr/AZss7SO9yNP
         bwNWGEMTZhervbzbLgqZfkWRWpOG3oafiljAEa9gksdZOG22V4D3D2NJOUrNJ4KosJX2
         0v3YHCNDeRI6sJ5+a71r/08eAvNT1hCgG/EBqRsUlJDClO0xIz3vBPpgauY3GBsjyCWq
         LVk57yqLCFyg/1UvIXRn5sRBN7szykaIv4yIkf0jgp9Ljwjt4JCP5T0N6XGq8gGv3Sue
         +GDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057731; x=1796662531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        b=bW4K1fMM+HEqkAdH+skFrKgyWTlCR5Rw4syBCbLbD4Qgv+pCvX8FvnzUfYSigR7MEe
         AsJK+7ywIltOTLOfWbua0Avdbrz2uBOvd7TznCfi0kMExMplmLBRD6vpdPMbi9wmLtVL
         agurqTmDQT//FZwUqJMmtOliJFUyJKTUdJz8Bi+PPICgcY/QLtXyVONuf3wN3xXLbZ44
         l6qmLvjOSjJfUmnlNBR0IgFr9PvWx9TwMsfIki2p3CkkVS/04sEFSIJCBsz91L7h2NkV
         I1TvTuPWgu34ODKoIi2XIlgJofd88lqrde9NNaDYH4NCQ0p3UiVqIDbtNQiZsMuNO+Tg
         qtXQ==
X-Forwarded-Encrypted: i=1; AL+hErEBzGRFrxsNHqKGKS2veAgJYv36SwUYrOz7T54JbZF9ykd7aXjxUeakeLQRH9syi8ns9cY6T+rpDy/qZw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+wVgI/n313IyPJweT845ClMBzi6bLetZ/TtteXlVWyiWy1I3oS
	smB/BaodNV5QXoqdAs5QhH8tDJ4GfdjGo9wo52cj29PRwiqNu0U+JwtjffxNe4GJyB/xV96JFCN
	Em2sZIyrFTlmmlZzTwoMAcPlN87yhbGOpuo3JqmhZXQZR00jrnFcvKMFDGmU0D9/A+MVfXYrREa
	cHQTtqxgfn11irS7kCfg3qn/iCXxrgLZCPiwonRvMp
X-Gm-Gg: AZFdTZdLvQpGYL1I5BnUfw6yXANm6uGHpsMtIdqfMeZK/mrj/M9cwAapVq0DfqW2smS
	C4hgvnyrgVf+vuaLVt9cxN8nXkP5CsfhQh/SQkji4zEdIKCDykDpJy6OcPpLO4+U6H4Wi2ir2l8
	zBp+DBH3TG5wK7CvyFb/FTLZNjx/HnPYCRTzgBsUzSME80FvQNZHdT3NgIeg==
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b41c8fcd3fmr31511599a91.10.1796057730724;
        Mon, 30 Nov 2026 08:55:30 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b41c8fcd3fmr31511561a91.10.1796057730181; Mon, 30 Nov 2026
 08:55:30 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123084218.673382-1-b-padhi@ti.com> <20261123084218.673382-3-b-padhi@ti.com>
 <CAPx+jO9LhihGLHYSFR4Wd8GhOu_AC7tE49OJxrVEVAJyEDHhiw@mail.gmail.com> <DN59Q36YML41.3A4ZDCDQ69O9C@kernel.org>
In-Reply-To: <DN59Q36YML41.3A4ZDCDQ69O9C@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:55:18 +0100
X-Gm-Features: Aa3M54pNwoGBH81H0cJJQ089kg6WdRtnhCDMbb71uxIebi5VwZfIEbNXbfCuTRY
Message-ID: <CAPx+jO-tpVdC+tQwgGsBOsEjCuco_d0G7re7fGbB99au+s2jmw@mail.gmail.com>
Subject: Re: [PATCH 2/2] driver core: platform: Allow drivers to skip PM
 domain power-on at probe
To: Danilo Krummrich <dakr@kernel.org>, Beleswar Padhi <b-padhi@ti.com>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
        pavel@kernel.org, lenb@kernel.org, ulfh@kernel.org,
        sid9.karanam@gmail.com, afd@ti.com, nm@ti.com, vigneshr@ti.com,
        u-kumar1@ti.com, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: AYFGmvFOwHzdkjZlrnyZrLcniq0brgUV
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0daa83 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=S1ujOLA__y-L8TvkWQMA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX0KGEjp9wpEGL
 Mf8pNrdhQgtHdrbOp9xkOELlBc7q5cu807vOOHnLTgfH/YoMMCDdj+N5mFym130plUeCs24pCec
 FGp6ZWeL/FPP9sXwbOKKP4GKziBTsgI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX0ur1sl+FwaK1
 gxHR5ZYmJFUUGVu6BxeGd9IHrIgEnv0b0pe/HWNVkFv3XyE2y7cmP6Y3TjBHHdx23kWI01KqlHO
 4gWTQr5JN6xes7leB2lpjn/acd1IgHkS822V4jYVY0eLCHs3BhBawupewWu3tfniZiVMABnjAnu
 9GQ1E8kjCscRUwZq0r5GcfJjMsILUAzjA2iyZ8619emBTHQ8zkLkS0mkOcf0RHrfCzhXhKKcI6A
 tWlFyr2/XPH/vFNCpes2IfyaiOTrTmvHxxOnQK1uwJgH16gOU1kpMDIHGSd+5jVjza2WK4AjspX
 GzcjJULDkfhcA8CCn0RfiD8KTQisGT7nKRb1UH++czIKAPJ9lbtqFs/qvtmcgssx8ZIlgjtJHTl
 nzb5xLGZxYN5lBk57HipTJMrncHZXC19yCF1iRH0Zn6qVU+AKl5vyf+BsT0ulL6ASxBa2XJVK6W
 0aMI8RqPGSQYDr7xD/w==
X-Proofpoint-GUID: AYFGmvFOwHzdkjZlrnyZrLcniq0brgUV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

On Thu, Nov 26, 2026 at 5:03=E2=80=AFPM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> On Wed Nov 25, 2026 at 4:28 PM CET, Ulf Hansson wrote:
> > On Mon, Nov 23, 2026 at 9:43=E2=80=AFAM Beleswar Padhi <b-padhi@ti.com>=
 wrote:
> >> diff --git a/include/linux/platform_device.h b/include/linux/platform_=
device.h
> >> index 3bd0f1f0d8704..4d1679c4ea78e 100644
> >> --- a/include/linux/platform_device.h
> >> +++ b/include/linux/platform_device.h
> >> @@ -292,6 +292,14 @@ struct platform_driver {
> >>          * to setup and manage their own I/O address space.
> >>          */
> >>         bool driver_managed_dma;
> >> +       /*
> >> +        * By default the PM domain of a platform device is powered on=
 before
> >> +        * the driver's probe is invoked. Drivers that need to configu=
re the
> >> +        * device (e.g. hold it in reset) before its PM domain can be =
powered
> >> +        * on must set this flag, and are then responsible for powerin=
g on the
> >> +        * PM domain themselves.
> >> +        */
> >
> > I would appreciate it if we could be more to the point. We should not
> > need an entire book to explain what one variable is for. :-)
>
> Hm...to me the comment seems reasonable. What do you suggest instead?

The comment is reasonable - and I have no strong opinion if you insist
on having it like this.

Although to me the below would be sufficient.
"Tell dev_pm_domain_attach() to skip turning on the PM domain."

>
> >> +       bool pm_domain_no_power_on;
> >>  };

That said, I made some more thinking of the $subject series - and
there is an alternative solution that I believe could be a better
option.

Rather than controlling the parameters with the flag above for what
the platform bus should use when it calls dev_pm_domain_attach() - we
could instead tell it not to do the attach at all.

In this way, the corresponding platform driver can manage the
attaching itself, which allows it to control the behavior in a more
flexible way. We already do this for devices that have multiple PM
domains, so it would be kind of consistent with this. Instead of
calling the legacy dev_pm_domain_attach() API, the driver can use any
of the below APIs to manage the attach without enforcing the PM domain
to be turned on.

dev_pm_domain_attach_by_id|name() and dev|devm_pm_domain_attach_list()
doesn't turn on the PM domain.

What do you think?

Kind regards
Uffe
