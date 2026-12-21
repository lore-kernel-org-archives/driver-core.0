Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829110;
	b=1dYbRJeReyw3pWqcqvYdQxCxL2DV1QH/q9txi6blhbcJxZXQLYUUILm0FJ0oeFfGbfEN
	 ylzgPS7+kCYPLmCQIfz5pEDK49XH0AZht+q6kZS2YyPda2FdOJLSm/JDMOzeleN8RUa9b
	 kZ+nMfAVUKm+AXWFS0cXMfd57TKOw9rfK0b3Sz08F+QZc3AxjwQpcwrf5vKmvE/yIMMso
	 PXI6uDDlFefYtpy6MEXo6HMN3iMXCHo+fHjvZ7ce9BaCRid+HM9jxiNWJ6a9hY8V3oAbw
	 s3yvaETQzg8e4TWJEzRSufMKLk/+LubfPRZ5P6NYzjgtipDVCypQaTLiXXX+OkTziaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+11E7LSmfUvwig1ffKzA7BTJY2bb0HyS3Q/BQWGHDp8=;
	b=a6pvQchMxZ4F3iPYhlmjCKNbTw+PmDQTTHPaET8L6fEdz/NTNeb1yClbEMqbywW5/Vq8
	 ziiaJkJ0NI+1nxnPZucZQIcMtj5NXHlStIsXvoHpnwcPePeNthN25DRvTiZ/lcxCRftnp
	 /9s6ZDygbsD9iUSRX4PPT2OpUlyCeAj5ax5VuNM4/AC3j/5YPCLNQc8YAsK6YQVBlyHkn
	 wmO7nkTa5LVietSvsDhuSlrv+rv/NZ6OYnToB9BaOWjcJWNYQwjUUYHwRSoI8OHhxiRpS
	 5+9o/GI52aIke5L5PB7GMc4gIYrnNKsTd464gCm5xiwurpS6LG2RF/iAbxpaPAbPQQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L6Zb84Tj;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60D9606A31A
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 04:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L6Zb84Tj
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL10JX82554160;
	Mon, 21 Dec 2026 04:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+11E7L
	SmfUvwig1ffKzA7BTJY2bb0HyS3Q/BQWGHDp8=; b=L6Zb84TjBcdnVB0uaOQGAZ
	H5arncjLHpvz7i+KM37qWb8C6aR3let0szNzWnr8FpOEbdDRRDvc9K2BrAf5qDer
	h0qZZyIp2zhLsLjbglydqBR+zIhrJ/CY1pyR4cfPy32cIszHG5f6SWrZV8iMYPPR
	m6EKG199pZXSUT9Rcxqp90YSmh4xl7aldgl8xp3DS60kn/TEskK/GMwpEfFlg1JS
	Y7LgBFbGFhOh1sk1t0PkgqruKh5VMy/AceoEPkxToYfRXAOFUXKZ0EYpB4NsM9zR
	akx+lXHtWp48FGW7JduJE1iFWdvsy1fVJ9RIkFP+mhocVpy0NRydWcouVMPVKp6g
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpky5cy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:58:12 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aUQb4012546;
	Mon, 21 Dec 2026 04:58:11 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgudbc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 04:58:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL4w7qd42926412
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 04:58:07 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F344A20043;
	Mon, 21 Dec 2026 04:58:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C7C7920040;
	Mon, 21 Dec 2026 04:57:51 +0000 (GMT)
Received: from [9.39.20.205] (unknown [9.39.20.205])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 04:57:51 +0000 (GMT)
Message-ID: <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
Date: Mon, 21 Dec 2026 10:27:50 +0530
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
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: Jirka Hladky <jhladky@redhat.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org, christophe.leroy@csgroup.eu,
        kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        blum@kernel.org, mattst88@gmail.com, venkat88@linux.ibm.com,
        samir@linux.ibm.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXyqXvK6xMGEPH
 qMd+9oJwRq3WBis9JutVGdFKWrIT+tu9ALy33Q00ZB8xyVH7CHPCAXm0kRn864gSoI2O10U+jxR
 DihQV3YQiEQInPO8DZin4G6n9N2NFzIg5xDbHxJ6HEF8SmjYb8K7GGZNaD3mCsNiyA0IrI9xNt6
 fzHClIvb2UG5IQwtZUb16iyEz0TtIiHjDeDRkKrBY6Edw+7LP+bs2qeDdEivrOK3v9bzQlqi3WY
 NHH0YxEHQUqEF3Yszv2j+kGXjlc16iZZoUJ+mFHHncmwbKD6ib/GgdqZW5qWr9sicbFgcn638RZ
 fI66CRUcjExV2CrytbiGMcWe7zweU0yUkPO4zZEq8losw3H6yMg1ASY70aPasow/1Cmx9ltX0xO
 iOioU202w+7EV1skgxEd7lgceYLJ5/3tQ6DRyrRijULIK10+0uahFOMBdpuS01hiYKQSj90uuAA
 PS18YlD1fsD8lHM0ZZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX+mgWTRzewh0E
 MKmEzgguHPEIPC2+n0VCkUIn1a+55sJpNgb4A113dEImQqR9poEB0RbNoO2OwW1Ks9M/fDKNZzq
 UZGZwGahd28mIasxeUwuSnpnH4Dzq50=
X-Proofpoint-GUID: 4QUzK_binLTm8IDjlUjRXesWTQxzcd-6
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28b1e4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=20KFwNOVAAAA:8
 a=NmQNzYlNCHm99iDohPsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 9T_GLPXGY2vc4NvpPo6USVMfUUHJ1I-8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210012

Hi Jirka, Thanks for reviewing and testing the series.

On 12/18/26 8:45 AM, Jirka Hladky wrote:
> Hi Shrikanth,
> 

> 
> Tested on an IC922 (2x POWER9, PowerNV, SMT4, 160 CPUs), backported
> onto a RHEL 9 kernel together with Chen Yu's footprint series.
> Patch 1 needed adapting there because that kernel has no
> cache_of_set_id(), so the id path was not exercised.
> 
> Cache sizes and sharing in sysfs match the stock kernel (L1 32K per
> core, L2 512K and L3 10 MiB per core pair), there are no cacheinfo
> warnings in dmesg, and llc_bytes is now 10 MiB. Cache-aware
> scheduling then behaves as designed: memory-heavy NAS MG is kept out
> of aggregation, and small multi-threaded processes are aggregated.
> The stress-ng sem side effect is discussed in the footprint thread
> and predates this series.
> 
> On your patch 4 question: L2 and L3 are both unified here, so no
> split caches on POWER9 PowerNV either.

Right.

> 
> One small sysfs difference: besides the new uevent files, L2 and L3
> now show ways_of_associativity = 0, where the old code did not create
> the file. The generic code treats 0 as fully associative, which these
> caches are not.

I agree. I had seen that on powernv(power9), but on powerVM(power10) i hadn't.
I did miss to see the interpretation of it.
It could skiboot missing the corresponding entry or it is absent HW wise.

will look into it post the series.

> 
> Tested-by: Jirka Hladky <jhladky@redhat.com>
> 

Thanks for testing. Much appreciated.

> Thanks,
> Jirka Hladky
> Red Hat
> 

