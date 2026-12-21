Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830880;
	b=0aS/t+Bw+6/6EICmjx0Joe+D3bZYiIXwk2No370f0n6VM8duwcLrJM3ErpEvFyzNbJmY
	 /RCxAUnnio5GcvKPiLm0H3wUBJ7ErogsIx7OheRIhC0X4bflgCWOJ54yQmY3Po9rkiglW
	 5jXxp3NxDZG7NMTI1HWKpu+TBaYTPfYPBw7H1QfbtU3wxAIemD1R7xiA+u6LhaxZV+ySx
	 fpmWcKfOiIB67xZZMsHkBUUslsroaPYuYwpVX+OEIhbewGFPKg8Xv2fYccM+/I/Iu7Xus
	 BUa0umOoCbS4mAz1/8cAEzoBnPU3kVkeEBaMuPEee6fqtr0YlVy6a0sNgl3t5uguubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EH04PgY/QMwFhIWJWJts6RyWpFwB1VJqSli/T8tYH+Q=;
	b=vJilLyNe3ZsanoECgtivRRe+wJksaOgA0XnqZd9olktNBqTfzjZvmIJlSUDGiz9PgSSh
	 YiCxCaB3/IVYXpwCHarcjol4quU8CTwzFJUZEfogeDZ7DokGL3sGuhaU0ZEuipnPWzFjg
	 2kqGbR/BL54JXLkCoHu51fmt98mWunr1T08UMjbYVm9hZ2zhOKv1EdOijdjbKGkhhyl6S
	 pfHBYnSbREL0N2GECJ8Z1VZXslshej04aAchiD4BnMzNS6E8bbP0RYCgKvHLljsaOtMlT
	 kzHZC3VsdLR8rbssA3pQbOhqGUo8ZJIa+PyYEFK2IkJdIO3KaUAAQnDJIccWoJ8+CfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lbGaU18b;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC66606A31A
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 05:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lbGaU18b
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50Ec13096302;
	Mon, 21 Dec 2026 05:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=EH04Pg
	Y/QMwFhIWJWJts6RyWpFwB1VJqSli/T8tYH+Q=; b=lbGaU18baZpyVIBDf5lLa9
	f+kSx3wSgCUi4rb6bulNkuoyWbd41/MGDugNF4YaoW7QsWhs/yub/a9SgbusaGHp
	umkLYMWl2EU+O2XzpBIk3Cf0L/ysFV3NxMDDqF/eeSjnJUrPz4WJ2uSKQyUiVMWW
	T0QErTN1KwAFA4ouWxMM015JUJHgafqnsNNnqPTmtY/QzX6zM3PskYneNcNjj0rC
	nzrOm82be4fs6wjL5piom1iFUzs1lY1SuRL0cAJSDbi/TJnw1aPW98DOpSw+uERi
	nhsjK19TeNKBbTiiIZ6fQsPiPn7YJnanZ8EnBfjjnW2taRwOyagrDNMkzj+pPOrw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpky894-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 05:27:30 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agfC2769179;
	Mon, 21 Dec 2026 05:27:29 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pupc9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 05:27:29 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL5RPXl38928730
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 05:27:25 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8FD5420043;
	Mon, 21 Dec 2026 05:27:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 331E420040;
	Mon, 21 Dec 2026 05:27:09 +0000 (GMT)
Received: from [9.124.211.236] (unknown [9.124.211.236])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 05:27:08 +0000 (GMT)
Message-ID: <6e71dd95-fe47-479f-844c-f51cfc35ae2a@linux.ibm.com>
Date: Mon, 21 Dec 2026 10:57:08 +0530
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
To: Erhard Furtner <erhard_f@mailbox.org>, Matt Turner <mattst88@gmail.com>,
        Christian Zigotzky <chzigotzky@xenosoft.de>,
        Anatolij Gustschin <agust@denx.de>, oss@buserror.net,
        Geoff Levand <geoff@infradead.org>, glaubitz@physik.fu-berlin.de,
        chris.packham@alliedtelesis.co.nz, joakim.tjernlund@infinera.com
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
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
 <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
 <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfXxhGxqBLUGYUf
 Hop73zpOJeOkol7xS2gRyYaXrEHw5pjelZX7Di7r3OxBDyQS/iY7QxdhW6rTno3KT34wO6c65AL
 35KEuILq/iZZ3nvl9Mfeb6h8lzQxXK8cQjuCe+pzA8Umn3H8I0iPPPONtWl2zjqN51WKggMbPVz
 SVSi6WV9AB1nBfez1WtQZBAHlyrfos6VIxpil1lU7KlhJGJLI6GlM5iNdY7LpShviuLGBT9gskt
 RVdmjqEsa3JtCnjIqCeDIFPEHYBJYTMDs5ixs4iGXkMNxJ5I0EMf4WsHkUvbF515RGYKkhHYjKF
 mfm+lHs5FCURXe6NJIknzvDZ8gT13JDA6loXeajwX94HeuTNOGkuEABNg62ijxTFnoJ4gMJ4Qdl
 tTUuV70cox+VjcLLnnDIS4XEfKhRSqht3MAZG2lPJ5/34V8cEsMduaFj5zoieZx/KzZwAySRbgL
 SUj4DnY+7BBntGe7zww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX8xU5eRNBPdq9
 67jJyWiDHkY6WapJqB/V6gmCCktkwx8ghmAiQeJX3WbZTnfUQkwBmOgwIh+ZVdR18dQd2VgO5tf
 LRWv8BbwgsOf2dmRZN+D8pr6ZtmrVwg=
X-Proofpoint-GUID: BbUi9YzaCy80BTCJUJnLZ8bfFqcva7_Z
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28b8c3 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=dWhxD-HpUao1Cyyjin4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: GzDlbM3L4BVE2w8hjznKMy-xSxVqgqs2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210013

Hi Erhard. Thanks for testing.

On 12/21/26 4:21 AM, Erhard Furtner wrote:
> On 12/17/26 07:03, Shrikanth Hegde wrote:
>> Hi Matt, Thanks for trying it. Appreciated!
>>
>> On 12/15/26 1:00 AM, Matt Turner wrote:
>>> On Mon, Dec 14, 2026 at 5:44 AM Shrikanth Hegde <sshegde@linux.ibm.com> wrote:
>>>> Please test this series on other PowerPC platforms, particularly those
>>>> with different device-tree cache descriptions.
> 
> I tested the v4 series on top of v7.4 on my PowerMac G4 DP:
> 
>   # lscpu
> Architecture:          ppc
>    CPU op-mode(s):      32-bit
>    Byte Order:          Big Endian
> CPU(s):                2
>    On-line CPU(s) list: 0,1
> Model name:            7455, altivec supported
>    Model:               3.3 (pvr 8001 0303)
>    Thread(s) per core:  1
>    Core(s) per socket:  1
>    Socket(s):           2
>    BogoMIPS:            83.78
> Caches (sum of all):
>    L1d:                 64 KiB (2 instances)
>    L1i:                 64 KiB (2 instances)
>    L2:                  512 KiB (2 instances)
>    L3:                  4 MiB (2 instances)
> 
> The script shows FAILED with following output:

Script was written for powerVM. It may need more modification for
PowerNV. As jirka mentioned ways_of_associativity might be populated
as 0 in addition.

> 
>   # ./validate-cacheinfo.sh compare before after
> 
> Comparing cache sysfs values excluding id and uevent...
> cache sysfs values excluding id and uevent: PASS

This is a good indicator that values are same.

> 
> Comparing CPU online mask...
> CPU online mask: PASS
> 
> Comparing CPU offline mask...
> CPU offline mask: PASS
> 
> Comparing CPU possible mask...
> CPU possible mask: PASS
> 
> Comparing CPU present mask...
> CPU present mask: PASS
> 
> Comparing lscpu topology without cache IDs...
> lscpu topology without cache IDs: PASS
> 
> Expected generic-cacheinfo additions:
>    Before IDs:     0
>    After IDs:      4
>    Before uevents: 0
>    After uevents:  8
> 
> Cache IDs exposed by generic cacheinfo:
> CPU  INDEX   ID
> 0    index2  0
> 0    index3  0
> 1    index2  1
> 1    index3  1
> 
> Validating generic cache IDs...
> ERROR: cpu0/index0 has no shared_cpu_list
> ERROR: cpu0/index1 has no shared_cpu_list
> ERROR: cpu1/index0 has no shared_cpu_list
> ERROR: cpu1/index1 has no shared_cpu_list
> Cache ID validation: FAILED

> Informational files for manual inspection:
>    before/lscpu-cache.txt
>    after/lscpu-cache.txt
>    before/lscpu-extended.txt
>    after/lscpu-extended.txt
> 
> The lscpu CACHE column may legitimately change from contiguous
> userspace-generated values to sparse kernel-provided cache IDs.
> 
> The new id and uevent files are treated as expected ABI additions
> and are excluded from the compatibility diff.
> 
> Overall result: FAILED
>   # cat before/lscpu-cache.txt
> NAME ONE-SIZE ALL-SIZE WAYS TYPE        LEVEL SETS PHY-LINE COHERENCY-SIZE
> L1d       32K      64K    8 Data            1  128                      32
> L1i       32K      64K    8 Instruction     1  128                      32
> L2       256K     512K    8 Unified         2  512                      64
> L3         2M       4M    8 Unified         3 2048                     128
>   # cat after/lscpu-cache.txt
> NAME ONE-SIZE ALL-SIZE WAYS TYPE        LEVEL SETS PHY-LINE COHERENCY-SIZE
> L1d       32K      64K    8 Data            1  128                      32
> L1i       32K      64K    8 Instruction     1  128                      32
> L2       256K     512K    8 Unified         2  512                      64
> L3         2M       4M    8 Unified         3 2048                     128
> # cat before/lscpu-extended.txt
> CPU CORE SOCKET NODE L1d:L1i:L2:L3
>    0    0      0    - 0:0:0:0
>    1    1      1    - 1:1:1:1
>   # cat after/lscpu-extended.txt
> CPU CORE SOCKET NODE L1d:L1i:L2:L3
>    0    0      0    - 0:0:0:0
>    1    1      1    - 1:1:1:1
>

This is also a good indicator that values are same.

  
>> So far, we haven't seen split L2 caches, Which sashiko was quite
>> confident of.
>>
>> Let me cc few mores folks in MAINTAINERS file and ones i see may have
>> a different platform. Apologies in case i have missed anyone.
>>
>> Feel free to shout at me if it breaks your system.
>>
>> If i don't hear from anyone about split L2/L3 cache, i  plan to drop
>> PATCH 4 "cacheinfo: Support higher level split caches"
> 
> Also tested the series with patch 4 reverted and the G4 still boots.
> 

Good to know. So far, no split L2/L3 caches in field. Will wait until next year.

> Regards,
> Erhard

Happy holidays!!

