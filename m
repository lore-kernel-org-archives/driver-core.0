Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597551;
	b=zZyy+RfZNRRhljQSzTN1184q6ro/RnJpXdTRugJTtcihJ4eJSwMoHndg/IKVkQMBqznC
	 aeqDMQkYcU0QPQBqZpRkqvbrhM73jIlxpuhmi2T5G/U3XjiJJ3kcCExXnQZJK+3RZaOJe
	 9kQ/upLYeYkc0tfdlgPwaxsAW2cP57IExDjfs35g2BbVHp+fQXVkh+bw8Dwygv1o0wHeB
	 KssHDbWmTDRfX6/GsXG2bXHf8MDWx15sFmXQCxcXa1Z+7RxBFA0jGVaeaPzC+PFGOs8aH
	 xqkOqq9VaIK7lWHRoPX4V8TICadI4mtfHSlVYCD8t9FX09oYrgcHs85huDCkhavanaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
	b=kCBvd8WBeSDYiT4aXw6IkGLOlIx2ae61VMYNTfdP2tPFB6ih6xlijcSBRMcbvpTGJCRn
	 sghUeoliAn3F/da88MIY9Z1RPASsqoLexyOymfm4lXtFOuoBh30iH2CzGAuPEYpZEktcZ
	 VvDL9ajDCnU18B+MH3gD7Y7GSMakWnSa8ZHcWs4nyKjPy4pnP2fAS2WscQnhT5vWETIsx
	 +js/Hatdyx7tqfmhZYDAiZQxAlmLePLa80GojOzm4qgNim+hrTHPHqukgOE+l5Q0l24a0
	 Wp7Z8z1vTCXKUMzg/wJwJ04/Xnt+tB/KcrPLjq+xWGzL1kwNmRBvL+rEKWMuYkM0yRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I38yHPWF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TecOhEvi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4594606A689
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4594606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I38yHPWF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TecOhEvi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftTX2436781
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OIqdVn0sVWrb7N6BCewT37
	dw1GA56nqZXDVw+gGv/b4=; b=I38yHPWFtG2thH0JsB+OVa8V/YobItvNqwJ1Zc
	IiEKa7lOWJCmrWat1LUqJub4pjohe1M2/lFkufJBtXaER/SFKn8wbDcVcEntPFou
	L1UEvMkscYjuGUQp1AZFgWUEbJEiV8ZYUqOnsEV5HGzet2vyqZvEFDEtpi778g86
	P10vUfUu3GV1vXr52ZUJArb8xDz8p6L3barFSO9q7mDk2Ybn34gCVwegVDcc8M+u
	PSCBilp6wm4t4vjdtKlaoq6jKPa0FA2qT1QoP/jltpXSGc9KuhjsJCKCndMyUHI0
	EQdp2BasABcTPztQK4GnthQG2GeRleVi0VK0rf33F25Lw1vQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2n23-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so30509975ad.3
        for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 04:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597549; x=1798202349; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
        b=TecOhEviqn9DiludgScdaeYGowYOGliKJnI/XJa0IaqePjYBnNSmC+GOwHfA9XSujI
         hs1Vl+mOtQVENfdbf8elt6sK6eOZLfjCI+Fxt+lxdmHmL840UqlmCztLCvKj5T+RrRxg
         HELYVZsKxIO4VF/wkdYKWTltAD05uq8O9L9FWrNrCpisi1jb117hvtK+pm+13Mz8UxD4
         6GI4rjg2KAg1nwr5HPOCeSrBp/iVJU546Pl77XwwCufCXd8ykzN4Fb0Yln9dLWdoyJgQ
         uENjc499iNzvxjC8Z6bKG8QmnqgA6zOZHxDHrT/vaMg2NC3tjAwY8FSbQWkw5/u1xHdp
         /cZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597549; x=1798202349;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
        b=QC3ObmcS22lkJJUjLQm0p3/OLW8GarYD3fTY0K/TIJJFrNfOBIC8UCcHwAGMkfmrBS
         qF5C3vD9HoSt+8mQ+ndGNMuH/loHe6vq7stDB0vyV8adCn3vxd1VuyRnbdnXhBI0SnBj
         SsUP8HwTogi+9ALncT7db+jf+znKxWr56xEKIOLqL1FvryRUehKHPy1wcoBbMgOrSpZj
         FfcWshxHASwIwzRLZIZK8nrRVsBbNqcovCm92p4Uais1u0azqikY/rjbdiLJF6YZLhsT
         vPVHKNeINfVhdSmLiwfnEh+S1mdUz4Z0TfsXneH/1MXKzRbGNH6s9WEvgkX16EvKgCMA
         AOiQ==
X-Forwarded-Encrypted: i=1; AL+hErH+26IHAC+q/Wq1PxFlqC28ZXmJOFmtBkkuDokkVpu3hEQzHKjkiWU5lJhnjdI//xK17tf1u8/s77oY/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqXwmZDAXjjr6lDEwmiIv7H6qzdvi8KJvk6PJWUUW86h2S+hl0
	r2eR2in1y+3Lf5L5LzDkJ0V3LBHsed9PUko3JMWfQz71rvCpOk4HdqO+6fbFpgF6vei9Ja7WFDJ
	b+s65rMlb/uR/6AyTVO877gtACusrrer0VReWGWkxeXJQze7XN5egHCiTXn6dRz06gw==
X-Gm-Gg: AZFdTZd+/viWU28mCthSmcEUUV2QhJPxLyGN67psifJ+DVTYXj0OLCGDPq3uVaKrwy0
	IPjH1mLGPQgILLeI7FBkAM3/AxHH+HCN525LVyRuDuOTwWX7D8LMmg9SDPv5TGfyqyWGa1dbivr
	AUQVBXlzRMXtECGP0EY8R3KYpOxTLeMsQBQJ79hhM5caT+xtEmVC6Qdv88Ne1TD3XJMMTRTc9u7
	SvOg3k9AFkHAfDbFdsuN4ajUzSCLx5AfqHBlQvHcEv23JfDMblueFP5gXUpYIQ6uWgGMDHfN762
	UPs5ajI9DQCmuxHgrL7qLedH5KDjSL9YTeQRTarOWJu4WwFNDvCRmNb/CIgxfSkboPQsPTRgs5H
	cgqpnuZwzxB+VXwKydrDW5pctW1vN4XYVy0rE4VHQS3tohVr8HvF1wAxs0wReoA0OnPvu7niQXP
	eBF0N8ue6nmJLbnpxDMEE/pOQ0RSfBePSL2C2GouOdQPvUwoLtuH8zrAF5csl3WNr8CfcPBPiuS
	Z0=
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr52440345ad.19.1797597549276;
        Fri, 18 Dec 2026 04:39:09 -0800 (PST)
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr52439985ad.19.1797597548723;
        Fri, 18 Dec 2026 04:39:08 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:08 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v5 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Fri, 18 Dec 2026 18:08:47 +0530
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFcpJWsC/43OwYrDIBQF0F8prmvRpzHa1fzHMAujL40ljVNNw
 pSSfx/TwjCLFrJ5cOFy7ruTjClgJsfdnSScQw5xKKHa74jr7HBCGnzJBBgoppmk2XXopzH0tIk
 xj7RNeJ1wcDda6r4Pw4lqVE0LQtdWWlKg74Rt+HmMfH49c56aM7pxlddGF/IY0+3xxQxr7zlom
 N4yOANlFCrBwdZcKGM+Ys6H62R7Fy+XQzlk3Z3FPxnMJlkUWWmPXBlptKvfyPJP5sCrTbIssua
 Vl6pBlKx9IS/L8guc8l4KoQEAAA==
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=5478;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=eSSQ5U0fe/xH4twmphrGCGvh9xQLp/HCPvI8R+wULik=;
 b=zRihMQ0Anb4GA3zc4kLHh2YmWE0lpJTmHUW/6DSCLbN3bZOG+/zDfN/FpzeWZD+CCNBCWLsWx
 tEWyrxM4GtXDB+/3Bkhw/Rluis06/OwJM5F32NuiREJMEHQH68tpsZO
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25296e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1TW4wVbruBlN
 UI27a4T9At3zz4vKu1tk67tCGarsJPE73lUmIbjHu8ytDPha43Ai+KbyKeT7ZzH917TQf/lmih2
 LitHEk8NJYMJpPLfCLUuewD0mdwaZTzTrO215KvMcPnEs06ZtYYbYgKv5j/mvD+DfwFBdcyNSr0
 dia//cGmpnKi/oRq8jslRsNdmUAprfw6MMjUmedJN18QWhdsKkK79C5R+V0dxxERObWiyDrX5sZ
 6tli1a6lJcXCkCAGMjgf9rAfv2d1AfmQDfWmeW8/ubQ5K6reUs0Rd8rwlEx31NmuVVhgP5/u/rM
 cqpKtqFGLLKE/EucA17yunhV5RMM2l0tAnU9VFAUKLO10Uso3lMWANL50vejOi7e+LWjsX3pqQ/
 w4si0kCrIbSQqeMFJuGnexHes5AIi97smuNlNmsGjbHOe+bjQ0iHgedgETZ8P0ZTnuXDFVfCy0J
 dIJRzknq38WHTkLjDzQ==
X-Proofpoint-ORIG-GUID: NoLdOW2xvX4Mnfw2_KcOPpwjpK36qZDm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6rwo9yFU/7mz
 IrzMlnLRPZNN+3OIdkZbGfjvTbILAo0MspMu1vjLQlzOXHVT2br21aYU1+vUNmmtDEJv0CL9/S3
 dGfGr95F0kQ0JDnjb8MY6hzJE+8VE6w=
X-Proofpoint-GUID: NoLdOW2xvX4Mnfw2_KcOPpwjpK36qZDm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Schedutil's ability to reach boost frequencies depends on the policy
maximum, which caps the target frequency, and the per-CPU capacity
frequency reference, which anchors the utilization-to-frequency mapping.
CPU capacity normalization must also be reflected in cpufreq pressure.

This series addresses three related issues:

1. Disabling boost can leave the policy maximum at the boost ceiling.
   Allow the maximum to return to the non-boost limit when boost is
   disabled. This issue affects cpufreq generally, not just schedutil.

2. When boost is disabled at policy creation, the capacity frequency
   reference can reflect only the non-boost maximum. Base the reference
   on the highest available frequency regardless of boost state so that
   schedutil can reach boost frequencies when boost is enabled later.

3. On DT systems, policies initialized before final CPU capacity
   normalization can retain pressure calculated with the old capacities.
   Refresh cpufreq pressure after normalization to reflect the final
   CPU capacities.

Oleg Keri tested v2 and v3 on Lenovo Yoga Slim 7x Gen 11.
Felipe Infante de Castro tested v3 on Surface Laptop 7 15" (X1E-80-100).
Thanks to both for the Tested-by, these have not been picked up because
of the implementation changes.

Logs for the frequency fixes:

Before fix
----------
\# cd /sys/devices/system/cpu/cpufreq/
\# ls
boost  policy0  policy12  policy6
\# cat boost
0
\# cat policy6/scaling_max_freq
4454400
\# echo 1 > boost
\# cat policy6/scaling_max_freq
4723200
\# echo 0 > boost
\# cat policy6/scaling_max_freq
4723200
\# cat policy6/cpuinfo_max_freq
4723200

\# echo 1 > boost
\# cat policy6/stats/time_in_state
355200 36958
4454400 650
4588800 0
4723200 0

After fix
---------
\# cd /sys/devices/system/cpu/cpufreq/
\# ls
boost  policy0  policy12  policy6
\# cat boost
0
\# cat policy6/scaling_max_freq
4454400
\# echo 1 > boost
\# cat policy6/scaling_max_freq
4723200
\# echo 0 > policy6/boost
\# cat policy6/scaling_max_freq
4454400
\# cat policy6/cpuinfo_max_freq
4454400

\# cat policy6/boost
0
\# cat policy6/stats/time_in_state
355200 40147
4454400 79
4588800 0
4723200 0
\# echo 1 > policy6/boost
\# cat policy6/stats/time_in_state
355200 44834
4454400 93
4588800 25
4723200 569

Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Changes in v5:
  - drop the frequency limit tracking entirely and instead add a 'forced' arg to
    cpufreq_frequency_table_cpuinfo to fix the issue of boost disable not bringing
    down the freq
  - patch 2/3 now uses a function to find the table max again, but with simpler
    implementation (thanks Zhongqiu).
  - Link to v4: https://lore.kernel.org/r/20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com

Changes in v4:
  - patch ordering is now changed - fix for freq not returning to non-boost is now
    patch 1 and self sustaining, and fix for boost freq not actually being used is
    patch 2, dependent on patch 1. There is a new patch 3 fixing pressure reflecting
    stale values. The broader idea is back to using v2 logic.
  - Track max_base_freq and max_boost_freq in cpufreq_frequency_table_init_limits()
    after each successful table validation, including reinitialization of an existing
    policy, and before QoS initialization for new policies.
  - Use new limits in policy_set_boost() and seed capacity_freq_ref
  - Add cpufreq_refresh_pressure_all() to refresh pressure for all active policies
    after final CPU capacity normalization on DT systems.
  - Link to v3: https://lore.kernel.org/r/20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com

Changes in v3:
  - dropped max_table_freq field and added cpuinfo_frequency_table_max function to retrieve max
    available freq instead
  - changed the condition in policy_set_boost for not relying in cpuinfo max_freq to be whether
    boost frequencies are available, instead of whether a freq table is present.
  - changed fixes tag for second patch to Fixes: db80ad776cd2 ("cpufreq: Remove driver default
    policy->min/max init") - thanks to Zhongqiu Han for the checks and suggestions
  - Link to v2: https://lore.kernel.org/r/20260908-schedutil-boost-frequency-handling-v2-0-25312a713699@oss.qualcomm.com

Changes in v2:
  - introduced max_table_freq/max_base_freq fields in cpufreq policy struct to use for seeding
    capacity freq ref and handle frequency switching during boost cycling.
  - does not try to update get_next_freq or drop the one way guard in cpufreq_frequency_table_cpuinfo
    anymore
  - Link to v1: https://lore.kernel.org/all/20260806044230.909961-1-sibi.sankar@oss.qualcomm.com/

---
Ananthu C V (3):
      cpufreq: fix policy max not returning to non-boost freq on boost disable
      arch_topology: seed capacity_freq_ref with highest available frequency
      cpufreq: Refresh pressure after CPU capacity normalization

 drivers/base/arch_topology.c | 10 +++++++++-
 drivers/cpufreq/cpufreq.c    | 26 +++++++++++++++++++++++++-
 drivers/cpufreq/freq_table.c |  6 +++---
 include/linux/cpufreq.h      | 17 ++++++++++++++++-
 4 files changed, 53 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260804-schedutil-boost-frequency-handling-8e6bf2387a4a

Best regards,
-- 
Ananthu C V <ananthu.cv@oss.qualcomm.com>

