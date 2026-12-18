Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573872;
	b=H8qjh09Lsb3XOd4EG5YODoIW2qaa5pCagIYFItN2PChiPLlFO7LwSKISGeycH4n9cs/5
	 Ox4LF9F0GmgxTop6f8i7ljR7qSHTnqFusQb4Eq5+pnG4wiSCqf/zfBTvbIDM++imaCCq4
	 EPD+1QQeqlUr005OQyn9wMCcnlr0xdypzFfmC3Lw+XYmVPWQkLcNIG2d52iV8dF28+u0e
	 YHyXknYwyu9Zle/sf2eai9o9hW1B8kxHmDiEntqkgkL9sjfn7Gx1YYt9EOzPOgPnyX7ni
	 NkgfjLwXFECIQMXMon8NTf0UwzgyqzwI38CilHBl06r6Obc2vMmTdCzBiq9xfX1Urqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0P9WTGPCrM9DR/vjfKGy7DE/UJu3PxN9WASRVmHLwMg=;
	b=5ZRwyHFZqCnRttGL3y+Uh69D11ER7KuD8i90Zc13uC5gAIFEJm9aIUWxnwqd+5MVl5Vy
	 r9lSYCKA01fz7p0OdFX2LhoiwVDkqxoTTt7d4LxAZ/ptgGisUMMSsFUuMtLXuYefAzdy5
	 DcBwnPrZI/qHCMhD/4hHgixUbtwx8a8T67QLQkUgKk9JSNGIGHloJ1+e+cd8GvTR+PJuD
	 AMzls0XpbGhTSL3SEn3Kn4rM6E0BKZ5qfiGNJ6EARj59ID6MY5I/dNwUnRyUg7ZF3w0XK
	 RzBvzKPbUQ5fd7uLslUJ4cTLjfi6BkPvnOBeF0xm+3WTbkuy8rd3u9L9MmzYxCZbhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E1hONDAm;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2F6606A31D
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 06:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E1hONDAm
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40Afe246445;
	Fri, 18 Dec 2026 06:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0P9WTG
	PCrM9DR/vjfKGy7DE/UJu3PxN9WASRVmHLwMg=; b=E1hONDAmSvGZbAK7en1yWQ
	wdnHu3ac6MyFykTIo33A3I3Q2SJ7/tl2DRcd9MGLCoS1SS4x4vFh5moKrVJBZaTY
	n3V2ihNct9Uo2IFsEprnWsYA8enVZ0oyaaFeOL+xBihLu/StLQHkE4Sz57FSEbrY
	3UhsaLpmNFIoSATlfvGPIZGSCMTvyUZ19cXTBSbfO5ikGQ8FmNF1wNFJ2A2SfVCi
	GdmOSsfo6/I1qGYz2VqhSAx2cuTghu0B/HBf5Vg3aIfRKZOvOutag/YpMv0Km2as
	O5qNpZp8dURZ3n9JTsQxDu6n+Tx7ZiTBo+HCrh1VURxFJDi0zcYS9yEtZwiAf88w
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwqbv4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:04:17 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nWOg3601555;
	Fri, 18 Dec 2026 06:04:16 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh0499x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:04:16 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI64BOX12910956
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:04:12 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D898720040;
	Fri, 18 Dec 2026 06:04:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 245B52004B;
	Fri, 18 Dec 2026 06:04:06 +0000 (GMT)
Received: from [9.124.209.187] (unknown [9.124.209.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 06:04:05 +0000 (GMT)
Message-ID: <8726d7b7-242d-429a-a700-44a72cde7c01@linux.ibm.com>
Date: Fri, 18 Dec 2026 11:33:55 +0530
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
Subject: Re: [PATCH v4 8/9] powerpc/cacheinfo: Move to generic cacheinfo
To: Matt Turner <mattst88@gmail.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org, christophe.leroy@csgroup.eu,
        kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        jhladky@redhat.com, blum@kernel.org, venkat88@linux.ibm.com,
        samir@linux.ibm.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <20261214104354.200832-9-sshegde@linux.ibm.com>
 <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b24cce1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=4pu18O9m7VFAyukSF58A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Cdc30aDNMGt2GxhPGnSP4b8_4wYKEdXt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXzPjZeOFeBTTm
 b12nvyqppxC26+4VOLWPpcx1qZwoo+qtqx9BcWuFZ2ew5uA1XXnDsaKR9BFEXfR2oVgOh2wos6Q
 P17rhmy8br9+5DBhxwaSOfAYBS03aqA=
X-Proofpoint-GUID: ebcBpofQWSrk3s52hWy2L0LWc5JfVPGd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXwFZzLYuQ6jBb
 f2S3GtCdJmUABVx3iP+cIb4vLdMLET8qpO5ofmQiaxcsVcPxO2WuuwbDjgTgTj8URMgSOsPC/vk
 kKOSwLc0W9YoHjurvSziGQOv+IBT6UyOZ5M9jBRzNNKX51ZDbkdTWgpEycDBOmtWkHFRtwv6vm5
 FiP4xckZeWPIIMmGVE81zVgxjy5hkVDkZAHYhXyBdsye2r+C1Oe2pc65FfucS59BG6s3GaAwZXD
 eAH1t9GNP5IJCja1BCI0aq4hDh6x5A2N3r1ow9yCeOXoZjXVJ8BNdPiTRq/XLDulNqnATR0ZGMm
 Bs8y7w15UlqLXub3mEEPduueqQ0/E4EdYOKQApNiTxTrYKJ364mh6iYlvzu0e/i5lSfNz7T+IF/
 z5qvIEykMv5pwcmmllvXhL20yXiwxmI4+c9DHrKqFnpm0/JxCvUa/lz1uScideQ8SvR0t0yO9US
 n1C3atdIbZaRK+1RfBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023

Hi Matt, thanks for going through the series.

On 12/15/26 1:03 AM, Matt Turner wrote:
> On Mon, Dec 14, 2026 at 5:45 AM Shrikanth Hegde <sshegde@linux.ibm.com> wrote:
>> @@ -6,10 +6,11 @@
>>    * Copyright (C) 2010 IBM Corporation
>>    */
>>
>> -
>>   #define pr_fmt(fmt) "mobility: " fmt
>>
>> +#include <linux/cacheinfo.h>
>>   #include <linux/cpu.h>
>> +#include <linux/cpuhplock.h>
> 
> <linux/cpu.h> already includes <linux/cpuhplock.h>. The removed blank
> line above pr_fmt is unrelated to this patch.

since there are header guards it doesn't matter. I prefer to add if the
apis are being used. Also its probably right to remove that blank line too.
We don;t need a separate patch for these coding style issues.


> 
>> @@ -367,20 +367,20 @@ void post_mobility_fixup(void)
>>         * We don't want CPUs to go online/offline while the device
>>         * tree is being updated.
>>         */
>> -     cpus_read_lock();
>>
>> +     cpus_read_lock();
>>        /*
>>         * It's common for the destination firmware to replace cache
> 
> This separates the comment from the cpus_read_lock() call it
> describes. I think the original layout should stay.

there is no change here. i will see why this showed up.
