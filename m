Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487466;
	b=dLcIzObpKrqTyCVjIEajr2Zdka3wvQJSmtWMxJvILn//taa2MGMcC/6hQedgj3qFN4Xg
	 x5BJgDtxAi8n/AQNtOyX5H9YhpDHjDJoZ3az8bmFoh05b3H6+cQbfBjNUYKXQODuKbK55
	 60whk3OXvXN/t7FNuw9aLrdmGa6dYgOtsNlCg5zhmJD2kdWXRp2njp1xPPqhNJ7EDiIO4
	 mj0NvlHLsst8P83yow/55BNtMcJr2EiAR/hbwTWDQh06uerw77tKHkYxnHYsNQIfpKn1k
	 QpcNfuh1uSSPe2CpMPgSaHrdOr/TZ6Gq0tpW2OvGpR9uEyyFseV9lz/FUubge+HBBbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iASINaGW56DYg3yrhyn5qIhF50HubedLyJk8iOjPzdo=;
	b=waxjlO4QF3EBGBK2myDY3eFF4t6QFc/cd9j4DhQ4ZlqkOsAM3Y+BSTSA4JsR6xxKDyoE
	 sbhZ81rP7oLn25gRAW7naAnbDlCP2CkA8QG5+u3w5kb7KDDUBJ7MqLBhCY8xxintNoOwz
	 CsqozzIbpAIAYTnAEHWE4w71k/VplVqQjUfjcp/Rio9N46AMHQIQv03N2WcEN7oxMMdHw
	 DuHU6Fpuy13f8HGXq6HRtKo7HZtB0W1BGrvJGtFpBOfl9UPuwGVDHZGEEeh711B8fs52V
	 O6vskz3FDetrxaY6A2Yz2pcjBZRrxn294Bwzrq9KjHaldC73T47w279eGe2WIprqMeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L009RZh5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1475D606A31D
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 06:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1475D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L009RZh5
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH40Bt31569168;
	Thu, 17 Dec 2026 06:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=iASINa
	GW56DYg3yrhyn5qIhF50HubedLyJk8iOjPzdo=; b=L009RZh5vf1Mlce6hbC81m
	a7XQJ4kzuX+cFnM/KfT1vohL8O0J2NvEiRzN3KVBq5ZFJ6d5fkgqtip4LLkhWhC6
	wbggljgrYDAFR4jQAZ+On1FPC+pzrRewOz9LpEevhh8zApmY9fBdZXyWy4r9RQBO
	0CH4r0jZbxfzsbIht8j0t1JF4JDCTqPO+0gp/cr3OdfGaI5y+DJw8JJ8yLb/G8Hp
	jfADZWuJivYMl7KjcwnIl2C3ikgJyqRwRwoHm9t2CfITdsZ5GWHQBXyeLTHjxXIJ
	Ax4rFY+A80YgCAUYp7Zvby9qGWOnbtuRKz2A/GWReKVi3akp1m/38K5fqrxXoaOA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpwt4d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:03:55 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3nRve772687;
	Thu, 17 Dec 2026 06:03:54 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptgjy9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:03:54 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BH63oYE15139084
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 06:03:50 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 42AA320043;
	Thu, 17 Dec 2026 06:03:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DD9B520040;
	Thu, 17 Dec 2026 06:03:43 +0000 (GMT)
Received: from [9.124.209.3] (unknown [9.124.209.3])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 06:03:43 +0000 (GMT)
Message-ID: <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
Date: Thu, 17 Dec 2026 11:33:42 +0530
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
To: Matt Turner <mattst88@gmail.com>,
        Christian Zigotzky <chzigotzky@xenosoft.de>,
        Anatolij Gustschin <agust@denx.de>, oss@buserror.net,
        Geoff Levand <geoff@infradead.org>, glaubitz@physik.fu-berlin.de,
        erhard_f@mailbox.org, chris.packham@alliedtelesis.co.nz,
        joakim.tjernlund@infinera.com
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
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: ozVmoeZ8f90yfVHNjSsW6z3jaqXg7-rI
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b237b4b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=pGLkceISAAAA:8 a=IbhQaLjfJ6SHB6wSb8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMyBTYWx0ZWRfXx/yCxs4cOvjy
 ZqblofLwSa9+47aAUVGyowOw0PMI6b8OGzwcj8k1QzkL48kS7MU2wQm1hfRckV0vARRH6fTqUdB
 frKdM8kY4OXkaLM2YOrMX78svNHW6yE=
X-Proofpoint-ORIG-GUID: J3fTiyThNbOmZSqNoRftRJ78E6vH07Q3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMyBTYWx0ZWRfX14rx6RcZ3Dbw
 px29ez9SCjJS/hKEtfnD4NcgvvoOre68cDlLOiUehsTu1nKPhsY5NB2SljewAzhOHmyu9+QFH7O
 vXO0nJ5VzSCuzj5IHmK40QbJupNgOzjUpNjvrezqnCW0Frpnb2lkvLKxzdpQ0uCOQsSSVriDI9V
 X1KkxjkiHZ21P+HXCKSbrYhkrZIcCwt/L3dsCd4BnPb5W1z6JBe1N2vbMcFuz6HRGgKLeFNQCXn
 euDWVeF1EDInEbsCDT+s9sjxeBIU/p3+94n0W9+UipfnbM8JdQoegeNzHvTXfC7q2GUtXPsErbx
 SWdMn3PYt8I4vtiz06siy6ffOCDRC7dLh8dhuVJCEyTJ/euscLF5L3C3GhG1yBltTpTjvnko3DK
 gqNKX6zbJBMfdjsxh2mctJf0D9UbnzaxM/OUzUdWPRzrFkUzGMnW7MHZ67iMqu12p1icdHa3EEe
 UKqc/4gAlDYz114B2NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170023

Hi Matt, Thanks for trying it. Appreciated!

On 12/15/26 1:00 AM, Matt Turner wrote:
> On Mon, Dec 14, 2026 at 5:44 AM Shrikanth Hegde <sshegde@linux.ibm.com> wrote:
>> Please test this series on other PowerPC platforms, particularly those
>> with different device-tree cache descriptions.
> 
> Tested on an iMac G4 (PowerMac6,1, 7448, ppc32, CONFIG_SMP=n) on top
> of v7.4-rc6.
> 
> Open Firmware on this machine describes only the L1 caches, as
> d-cache-* and i-cache-* properties on the cpu node. There is no
> l2-cache node, so the unified and split L2 paths (patches 2 and 4) are
> not exercised here.

So far, we haven't seen split L2 caches, Which sashiko was quite
confident of.

Let me cc few mores folks in MAINTAINERS file and ones i see may have
a different platform. Apologies in case i have missed anyone.

Feel free to shout at me if it breaks your system.

If i don't hear from anyone about split L2/L3 cache, i  plan to drop
PATCH 4 "cacheinfo: Support higher level split caches"

> 
> /sys/devices/system/cpu/cpu0/cache/index{0,1} report the same values as
> before (Data and Instruction, 16K, 4-way, 128 sets, 32-byte lines), and
> lscpu -C output is unchanged. No cacheinfo errors or warnings in dmesg.
> The only new file is uevent.
> 
> There is no id file, though. cache_of_set_id() never finds a match for
> a leaf whose fw_token is the cpu node itself, because
> match_cache_node() starts walking from the next level. So "additionally
> exposes id" in the cover letter is true for L2 and up, and for L1 on
> big-core systems through cacheinfo_get_arch_id(), but not for L1 in
> general.
> 
> Tested-by: Matt Turner <mattst88@gmail.com>

Thanks again!
