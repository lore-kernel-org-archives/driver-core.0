Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447455;
	b=IDAX/PjSEOLrt8tKiALW/nYyP7gWDzLw99RFhAoMreK++L5p49pQ2KmVP4lUSCIZBUFm
	 mPI+GpoooEFJ36GPqzZU/FDhrmasmmWDxJc7JAgsiOsNsJ52l9HDjLoQrrgSPnRowNy9n
	 ZRNfG9ccX/TMozmtS4BnnFVCZIe/8aHViRWxf/+8i5wbzGEeHm/W+UMoeL7asBD9qaHUW
	 INloet5T+uv00VgJ6gWa2CEHCtZVBPmkVxD5y9kGmnxp3q5Y5A3Hjmv2S3m0blL93COnP
	 FAbDNFviC7Zd+YJEM1cvuK1yamtxj/mC2UlUykHLHDAuaJpAu0JqGd6zdT/b0sH4BqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S3HDb0fZaZN26uIneRJkRKYkklE7Y4C2WR9hKXPC928=;
	b=ue6oxsyz/BodyBYGYn+s5/h3Au3mjqRYBazWLAmAlYVZHAJd5PJDd6EdRve3xMedkvVr
	 oRh1ckdXJDvMNXS5ULkj942rLH4cU36USLgZJR95guI1LbQ9OvWtdUSe7wghhMIbdE0O5
	 Wt2Uwqvtktd/O1w+pmC+IyqJxv6xV7wP3RLsWap+m7QTHDautiWIhQoqwIBDY6rITKonG
	 DDpzdxGyLyCdvFPF5fNtsecvFHxq9SX4xzXZVtkFFm7fv//WoSPt8SPgnsgH7/axJOX5F
	 07/vugiKDtZ16zeb73dClHR0POL6YlHL1XP1YgObdoXvG7u2NlptqX7r8qoa/EuhTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZLEX8bZx;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65081606A31F
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 08:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65081606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZLEX8bZx
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80udV2928972;
	Mon, 28 Dec 2026 08:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=S3HDb0
	fZaZN26uIneRJkRKYkklE7Y4C2WR9hKXPC928=; b=ZLEX8bZxIlQTYpqMaTpEw0
	2SVKtrIDhXf4elDAIqpiSY6Sv8Qe7YK746NPc+SJwvNEd+QDS9R4kW24t4mgEnJO
	6qSv/U1K1EbzUdknV5f6oDBg24mTP11vDxJCm8b00S6yDOJWaDTjKfDbF6ZW6bUQ
	iOg3O8SpT0EyGal5kk90UkDtPj7Kn/94uJ/NYUlawEC1FJ/quudCKXpdd/RjCSh8
	o2rB5m+runxcmmZMZQ2Qte+wsb2Pm1EN3k582zaT9RcbYSNnJlKgSFFbqTLQhVza
	oxwbKjRynWn286dB5kSuhWn8+xi2IpziF01BD9G+9H5fd9dfd/wqniP8MIFOzSxA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwyee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 08:43:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7na6W2633615;
	Mon, 28 Dec 2026 08:43:52 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjkupg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 08:43:52 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS8hoJA22741714
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 08:43:51 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A3B4C58058;
	Mon, 28 Dec 2026 08:43:50 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D6A7158059;
	Mon, 28 Dec 2026 08:43:43 +0000 (GMT)
Received: from [9.68.17.252] (unknown [9.68.17.252])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 08:43:43 +0000 (GMT)
Message-ID: <bda48e65-3293-4b55-81ce-08b925e124d9@linux.ibm.com>
Date: Mon, 28 Dec 2026 09:43:42 +0100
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
Subject: Re: [PATCH v2 2/6] sched: restore preferred CPUs when hotplug removes
 the last one
To: Yury Norov <ynorov@nvidia.com>, Peter Zijlstra <peterz@infradead.org>,
        Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Yury Norov <yury.norov@gmail.com>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Andrea Righi <arighi@nvidia.com>, Ben Segall <bsegall@google.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Danilo Krummrich <dakr@kernel.org>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Heiko Carstens <hca@linux.ibm.com>,
        Ilya Leoshkevich <iii@linux.ibm.com>, Johan Hovold <johan@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
        Mel Gorman <mgorman@suse.de>, Randy Dunlap <rdunlap@infradead.org>,
        Rasmus Villemoes <linux@rasmusvillemoes.dk>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Steven Rostedt
 <rostedt@goodmis.org>,
        Sven Schnelle <svens@linux.ibm.com>,
        Valentin Schneider <vschneid@redhat.com>,
        Vasily Gorbik <gor@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, driver-core@lists.linux.dev,
        linux-s390@vger.kernel.org, sashiko-bot@kernel.org
References: <20261215022449.1757605-1-ynorov@nvidia.com>
 <20261215022449.1757605-3-ynorov@nvidia.com>
Content-Language: en-US
From: Mete Durlu <meted@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-3-ynorov@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX7QANZCvJSM1e
 3YdKBBtvkyCruR1Dcq2N5ZuyUiMWQRhTzg/AlmtJ5KUpwKetA9qyEui7m9Ps07epc/CVyNql+p+
 P1sNeEpL67u5NKUGg3JGEsrUW6MvYliLGiOQOn7Om9yaEAwPKUXHYa8V61A55CFbSjfdbCG28ll
 VGWu0zp/gay4viHwqJWI7GeuS7GUIjTyRPzamScUxgWM1ouyOPj2saZMSINzTJKD/JorQP0Wtci
 vzN9NUZDyxm0yB1ja7MKiUpZl6kcALol8T/L6VTjfkgaFgfprwLxiy+f43Vh/uWjnQaMOz3YZrV
 Zo2AmRjccdjfnjwZ0d7FNV+2HztgL5Idtv6MaqP8BZI+FoLaVhtJZnT1DWFC+WHoMdqxx4CaNQ7
 C11q1jgKlB33035eCwfd+uXWkaz3W/aKLdvZi16arfcxjaXepuZbRD7r9dpmtTiJ+XYTyuTMinw
 Vo3cg9+s32uy8E2c4JA==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b32214a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=OtaU6LeFVPFOD7ZRgJQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: n_lJzI_V2d7NvaDobQdmCocTfuSwGD1K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX0tFIzFksAU+8
 9/D7cZzl6/n8pMO9eBVb72E2OvHZmQnW8Scrf1QZUfNvuk61y2/si9WaSPS8E5NDE+Quq7Bb4Y6
 IbiFf1rdcMkbvjHBReFS5taqZgDsq6s=
X-Proofpoint-ORIG-GUID: LNOpuStkUIsrSDnVN311d0-d_r0UycfC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032

On 15/12/2026 03:24, Yury Norov wrote:
> Offlining the last preferred CPU leaves cpu_preferred_mask empty. Normal
> fair load balancing stops, potentially leaving CPUs idle while having
> queued tasks.
> 
> Currently, steal governor is the only module that may modify the mask,
> so it takes care of it by resetting the mask to mirror the active cpumask.
> 
> The design allows alternative preferred cpumask managers; relying on
> loadable modules to maintain consistency of the core data structure
> is not worthwhile in general.
> 
> Restore all remaining active CPUs as preferred in sched_cpu_deactivate()
> path, without relying on the steal governor to recover.
> 
> Fixes: 4ee29b029058 ("sched/fair: Load balance only among preferred CPUs")
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>   kernel/sched/core.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 175b52a7ea79..1929be229e6c 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -8723,6 +8723,14 @@ int sched_cpu_deactivate(unsigned int cpu)
>   
>   	set_cpu_active(cpu, false);
>   
> +#ifdef CONFIG_PREFERRED_CPU
> +	if (cpumask_empty(cpu_preferred_mask)) {
> +		reset_preferred_cpumask();
> +		pr_notice("sched: last preferred CPU%u offlined; make all active CPUs preferred\n",
> +			  cpu);
> +	}
> +#endif
> +
>   	/*
>   	 * From this point forward, this CPU will refuse to run any task that
>   	 * is not: migrate_disable() or KTHREAD_IS_PER_CPU, and will actively


This looks great to me. Prevents misconfigurations killing fair
scheduling when there is eventually more than one mechanism
modifying the preferred cpu set to choose from.

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
