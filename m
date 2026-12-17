Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499751;
	b=cH2U7TLCnh33yvdo73lIeAYhcnnpamc9wtgloeefIjDaeU1fKJt0wHjuR3m8ZNYykEXs
	 VX70yw3VYqMUgEm2AZrfUbpxfz+AHNTWS0wl4gQM0fmCwNao0jNR+otY1OZR6ldkz9jK0
	 i7E5YTEHv4cvN/j6yPFozzfuqdb8sau3LusPKSQujse+acHVMhSAtIIpv1+xcoIke2nx+
	 Xf0VzGnzsn7Vj9afsFFNa/xtMDOGD3kziX4YU26xJGGw//6i+Btw8yX40CWJI2fflrhae
	 IkR8fo/KNuGokCiqpJK77MsCkEu9t4g9s/pGx30B7FqqhW9bdvYBKlouJaFezS76rxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
	b=GcWemrV/gwC5TRLvA1pKpotdqQkab0FDL9Z7HmX6OTup4nGKHtZg51xlRPtsaVHLZr6G
	 MnOVi2ySCauzLJaUjyRaIleSHKVoNqApGbTXDofzHpLnBpggCyUvdNuZudm7hFT50XqBY
	 s+RvfoT5U2pdncdLAz83uO4zw6pH//yjKyk6LsPA2ZH6Fr1OhnCyLQ7zOh6wNninbGbOF
	 PtzYAnjvuZII1+Ly0ipWYR4T7ffcgWqfXBXpm7BG4o6GM1elcwOpKrTGxmbKyte7mt5YW
	 CFvSl8Hc+4Hw0T9/BY2OwljMoq7vbMxNuCP7MuijPqgLKXrKHuc6wnx+14paEdxJvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gr+k7Tkw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80227606A692
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80227606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gr+k7Tkw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3x32772783
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=; b=Djij5QNDMK/DwJEY
	BozR9F1XHKmNIrFBNn1sSLZyjkYWTM+hb+9Z7pKXN+2dI28yaX4fdoUjr77gyevZ
	/tzRByy4HOhdaTUlA4cBpJ89jhaV7u9j4xgUCd+Gruhp6Qm/LV8mwvQarjdda0Qo
	YHbF/ucfKlP3pg+0CuLDVf768Rs2w86wuCnDDWxoQQ8LNuZ2P0a6QJC7Q5f/Ws0I
	vT6eysl70PadRAip08Tf1fb3SvQawqxTQh+Fl7+W+nzmm8eT2SIOCP+JvjPdXQt4
	T+0xmG32tjiyFUJM8lfgN1u7zrdiBBC3G0YUI2/4BtK0a3/j1kWq4tJCGG+7UUfA
	X3vYsQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e36ge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:29:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so5472575ad.1
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499748; x=1798104548; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=Gr+k7TkwtmpYGqgv9EhDagqOapLdRZp+0lmqMSZsECFqAxdXLFWZSsorFy2eJELkUm
         /R80COCSbHCmJ3gD8DV+AEEP6MZjpR1sX58axZ3d4GVVkjzUsNofNVtLiLgWD8G8A6hu
         GmtPEX3ospI2cPw8ioIL4Uf/59R0BD69NEmAbTHHmBfZ1js73Hpz06be0HZmssCbdtyO
         A9f/Vgvwv35/Yfgv46VSJGCUZaX2+hgSBVqveYFRoGlFO9pXQvaO5/0cGXh7pjANQ8Fk
         bJ2vuYkc/6miaK/PCzcaIPDFfO/IIRdzdAgWGWQBnamtdaBqyngLIb6naOV93PM5U78u
         IOGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499748; x=1798104548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=X92eIsRoffjC60MjCkIi/0nJlQpPrryRK7CMyKaZND0K3Bt3FO3mM7rRZxcqnBsQEA
         XCrAlZZUzWHvTUVukV3KI8VqazZ7n/nyqW2ybitYNWU1xMEUxtyf0g6iD8R0pLbG0b4T
         xOy4tTYZy8suF3UCcTEWfp4arSEOLp7Y30e0irnw97QekNFKhHQM5wsyVeFA3KvdNsfd
         0VLfEUCjJVQ0qIpHGH7ztCpJR3bciluRRl/TnHBunmprDPW1VjaIafHHOluDquClCLKL
         rtSq18WC+0MVx3LIzjYBxQM9gElIqwOREa0m77u4KOOln7eevHVYrLyC5orcnHvjBB9R
         C2Vw==
X-Forwarded-Encrypted: i=1; AL+hErHl00bptHui8qZjHGWW2W3DFuUSSWRLEGNooWwkOi6Vr56nK2z/x6iz9jy2oWsBQEopqF4YDlUBrfk1eA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYFYittVOrKI3sobYahC2WOByA5GdKiuK+ByKW3jmfUHAV2Ha7
	R874f+AHLsrx/6WejbqsWSZmHSp/bruXpyHMoIZiaO9sBdhIpgrY2bzCp8aMouqSF1IuU0q0KHL
	t4wvpzRj5d2P5zL80KZuDpiGRpL8GZJc4jw0K/68ZaaLTKFNZT5LehSqC/4p7nVQ/zw==
X-Gm-Gg: AZFdTZc0y6N6L+84W/URFTcQs00z7tiJd3H7dvA1Qs/QpC+4V8YhGkCdJbL3NGQ8Krf
	Uy77SMrhpAJuecYoMQuy6i4EgIlDZa7F6bKol2zL4SyEanrfCIxxUaoXaoUEKAiYoPs+6e1/Gia
	NDQzqeF7vBfgYp5w/irrdbaZMI5h2KKnLiquBCnYqcVXISmB0SUAGIfvVpqbton8K+wJSj9tKN7
	IJAgBsoRq48Y5C7DTsH9NUa/pv/TAIjxR2j4Sumnwi8N7cGJeVkyw+CvP2qUTTkArDKwwlcQ/yd
	+N/X41LqjN+k8/hilMgLRup0Liv6SC2vsV7Rx1/prynKWRgdvHOTF8vrd/T81NYfcbiS4qLHU1A
	h/AQjYN+h5St7k0FMsCwShwJ4uSdgfhF34eePMx62d/yOe5qhzPhwZy08hKVjEY7qmfESySZ5Wo
	tlMYuTo43hAcR13PBGaB+CMT5kZlS04utXKp0=
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739295ad.4.1797499748091;
        Thu, 17 Dec 2026 01:29:08 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739055ad.4.1797499747566;
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm68842535ad.12.2026.12.17.01.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Message-ID: <fcb9bc58-e7c3-4221-85d8-7fa5d58b6868@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:29:00 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: "ping.li" <leeonion.muyu@gmail.com>, Ben Horgan <ben.horgan@arm.com>
Cc: James Morse <james.morse@arm.com>,
        Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
 <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
 <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
 <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23ab65 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=_dSDoiK6od0spnLLy_cA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: VjkZ-BpGJvZYfy-qsEKgc6m5lfguF3It
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX3Nf9n32JeUFp
 Ym0QUvXFiqVhJaMkvQ5IdHvFnvOL3HoTLVyCfxPyFxwrVymfyqf5vtAzzQ8dfgjl+q3apkktEda
 mWt+rSN07k9kcWa651fcsZd+neyzVqU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX6hxTC1SPYSgY
 krnh7TcDeKxmossbkEPHu7twukGS/J3UhoY8nqrHlQ4Hoh0f/imtuP7gzFuAbk/5mzwJFvYQumS
 jMmXerwh5xLrM4P2Xzj/gaGIStr1d9c6H6LTfJy1YO9iOPf8UKYcvLyXxbAnm6/RlJNFqzSx1hJ
 pO1D51PnSCowJeVOGtoyOaKGRkjPO3yyx1A6KwnmZ4LfCA7cClsV5DNl7fPx2SWGJluxhA0aPc3
 7ZYo/sgCGn4Sm5IO/orb9pXsRH+rTkAaJNUJPn4y5hI1oAYszG/swy4WoRtgD1DBm7hizQQC8Xs
 QcJXvjX77PknJs+qsK1IqWdynQ2WSQuuPP6XU7At/JoZU1Y1eXVvQFkMgV7qxaF0difDcrdPMda
 WHCfpKxU9dMGUam3irhUZhD2DmiXJuQpjlnXzBhhmt7lwK8Dwg0Xd4FGci0tTI9/ZlGeL/aBvcw
 kKMUsH79rXyc2sH7AAw==
X-Proofpoint-ORIG-GUID: VjkZ-BpGJvZYfy-qsEKgc6m5lfguF3It
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037



On 12/16/2026 8:14 PM, ping.li wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> Hi Ben,
> 
> On 16/12/2026 11:26, Ben Horgan wrote:
>> It would be good if there is one. I expect it's still at the
>> experimenting on fpgas stage though. I am not going to impose any
>> extra prerequisites for new DT bindings over what is imposed by the
>> DT maintainers but I was under the impression that fpga wouldn't
>> count as a real user. Please let me know if I've interpreted the
>> situation correctly or not.
> 
> On the board DTS: providing the complete DTS file and merging it into
> the community may be a bit difficult - it needs internal discussion
> and will take some time. That is why I initially shared only the key
> part of the DDR MSC node, which can be made public directly.
> 
> Yes, we are currently at the FPGA stage. We plan to base our
> subsequent production kernel on the 2026 LTS kernel, which is also why
> I am pushing some of the MPAM features our platform needs towards
> master. If some patches are still under discussion when the chip comes
> back, for example the device tree series support, we would have to
> cherry-pick them from the community first for feature completeness.
> But patches that have not entered master cannot have their quality
> fully guaranteed, and that is not what we would like to see.
> 
> Actually, I initially assumed the DDR MSC would be a very common case:
> after all, MPAM was introduced in Armv8.4 (as an optional feature),
> and it is drawn in the MPAM specification's diagrams.
> 

Hi Ben, Ping, Rob

Thanks, Ping, for sharing the DTS excerpt and clarifying that the
testing was done on the FPGA prototype.

Hi Rob, is that enough to support the memory-controller MSC binding,
or should I defer it until a platform DTS can be submitted?


> Thanks,
> Ping

-- 
Thx and BRs,
Yin

