Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324086;
	b=wXxs16Xv4o6Qgkt6V3NSXWjTe4U17Wtv/DNoiYiRrVzn1ewy8xDKPr7Ify87ZcVKGH6k
	 F8uWxujAQTQPZ2X2eM7sAp0Sa052xT+eYYeqwT4l2FMF2hksF4kX1TA0YcssR+CEnF0XD
	 W/PAh5teE1mXWOxy+yYYuVAllAbBT2s90rACQsxfYXSXH4rn9bcwgaVXR7koO/fdGC1CA
	 qMjqo5S1iEvRe8KpXahvtq8KA2gTCc+rqaeEdWXgRnWw6lH7idSVjvd77/xBflWa5npg5
	 L3Yg2v9WBb2E2NGkAZHH6uuZ/QmEy2VMNfSClfS06hC79EpoPdbTYpYVuc3HvKTneKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpkBUBVruby7s6DJESuenSHcaaA949UvYQ/mCspsj7U=;
	b=WRCYORDr2KTT2nHeilbR9ho3Gx9qZ29gt1rqYh8IVWEK3K0xnq1ZgypqXcb6MPmaDVSq
	 Vb1pHclYCAOijp0UQH4AIqDWT0FaRHR1RN66Cd/oanpgDByMAKs8pbOxWdflxtL3CNUta
	 eEa0wehtCrSL+O2BwTKHcv6Vqd6n5upVJJLJl/eTV8e3+DQ+hmw1XuRPsm3MhAeyE0ktK
	 JhHidqz3PxYHUPU7eqRq2crscKJoE3T6pIvpSHKLHHsY99QSKIMdnDDdvpAPB9K2S8SUZ
	 21e5tzxtqeAf7HbaAYQ5e1FVD5N5ehrKD6WhKp7ACm447QvG/gkx7K0Gaz7zFdqiSrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFMw18F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R70VLrAo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BC8606A326
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BC8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFMw18F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R70VLrAo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKiZ2763124
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hpkBUBVruby7s6DJESuenS
	HcaaA949UvYQ/mCspsj7U=; b=pXFMw18Fed3QirA9T2elx0kl4EO+8AJjMt5H7n
	Djdtp44pgHGpppXbbVsWAtyIHBaTkfa+WM8DVZt++qBrbhtetXLgGkr+ScMXPDxn
	z0884iWvKfRE8x+mv9CYt0Q9NZucFgXGPosbqV1a4xDR180Nhs/5JhuR+5ZhnbIX
	yp5LV24XyALg4ne7kvekoXtsI4Di+CDO8oynd6K8SXkg2xkglh1mU8AJ/KAp9ZkU
	Rh3RnG48vKxhSYWOQrI6MgGQW7P/vz61tlnTwo7Q3AbOBIFdsQkjnoBGkPey6ctI
	JClB30INQ5q7rVjkIQPpT1x1W14mAmcbIZz9UyM+ZKAo8FQw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa84b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:24 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so8492155ad.3
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 00:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324084; x=1797928884; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hpkBUBVruby7s6DJESuenSHcaaA949UvYQ/mCspsj7U=;
        b=R70VLrAomHQTGutbYiT9Fb4uNybGI0Tr1dYr42tjHLRcNbdEdBdFDupoBFrMBifGfo
         yazKJUj0nVgDwzmqfCgyPRZSV9CsMW9wG7lkpgA7IK48x0z/saYrRAVUZe8CqBqFkynD
         JraakI2lrO/RMNct6PAx1uTNgYxKENMYvF1sVX6JNflRd7+5XlqTOqSs54cNlZx42XIk
         3gy5qXF1VvixxsNYwz7wLhGkxF1BUa535G9AffsGvlZoy6PXonN4huHAd1QSZBxUTnDp
         JqLuk7Woq02DXtM1TMEEloiXN70A+9UWcm018hiBsGCwYredylhso6ozf5rWWx+tHjT7
         xSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324084; x=1797928884;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hpkBUBVruby7s6DJESuenSHcaaA949UvYQ/mCspsj7U=;
        b=pvG/XdcB9oxH653M7TGJq1G7BnKSlKuax/bEWTse+af7Wy0ChYrJZlhsuST1yGWAjE
         IVU6M/mfUHHAdhD+/nyy+FQX+g5lWQA1SSyUu9AKn0xgxYXpkkOJA5tAMvQPxjT7MEOT
         rftIacte7RUzcsYb1NA4RhxBHc/RZB6tr1RGfOrmk9lX3MsUZ9FRRZ2w3+kI27YK2448
         jJJBpPaoR2lbMN/I4M6OPde7lPxRtFXHgFnlo0buoVuOWsR0G0zSvj9w7sbbCZC21uZR
         DFHADmGfgBilEwHs8cnLOoRbRPzLomT8FmzpaVK5Gu+jUKePUcijDIHR/ikrbBsZ5qBW
         1H2Q==
X-Forwarded-Encrypted: i=1; AL+hErFB5Ub1v4PcOMrxvCys243i9CDA7gFZAj6e5Nm0V7KXywhD9qgAVzDuXSN9yPFJYO6ECgXE9ITx1/K70g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Oyzm5ntaey4Rv3KMTUcVLfhPZ8/RMxufBPQjk7bnrkQGF0crv
	kUaUoBx00xRotf6+r+RQsnAQGQJ2tuha4mbfVofrRTNL8Qi6vnWKUKOqClA1meEC2PIq1ieB2av
	ZM+4wBch6dfibfE3bSjkAPUyaXQIz8NiCWPkt9sLxGsQHZ8lhZGPmihuYe5UrTJESGw==
X-Gm-Gg: AZFdTZczkD1fvf6mkhQcKtVzn45hOMwDixPCe1qKvawGixz9PG77leMPwKvl08L+ADt
	n0xUGzN4APChNh/8XekU2dTLhr4sHsmqtZ4Nm+HWZBuyXARAPCTLpUGtcxUO5a9p22iS9VwhbCs
	viZHCj1iLrVP9fPJHzwNF4aXOtgqW49JGwnLRbvxzCpPZvdTF4+UdSqLT1iHvnq2rWjdt/00AC7
	AcewTBAihkXnd5yFCIwbiqA1mztIUn0JJwovv3qYY9buzJDPhjK3VB6L/3ksqKlH1C8Iwki0Boo
	g10UyGi+3IEG7d1ECE1TAxq/21TCxKA06E7srXfor+6aa1NK09F2NpT9RLcUg1AarH4MrXphnkW
	4N1dtHSIq2ob4L+JPJtK35Ikg3tiKhBoNcpMlvCK0+WwSSSc56D1deV+ZJzGVvLtEkfuNxAMo3y
	m3zX0GwCWKjHyv8brFOosiChK4qVW7urZIhNSEyGlfD3fGrgs9kGxg4bNHt3YlVGm5
X-Received: by 2002:a17:903:245:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f4a93e261cmr80119605ad.50.1797324083784;
        Tue, 15 Dec 2026 00:41:23 -0800 (PST)
X-Received: by 2002:a17:903:245:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f4a93e261cmr80119425ad.50.1797324083232;
        Tue, 15 Dec 2026 00:41:23 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:22 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v4 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Tue, 15 Dec 2026 14:11:03 +0530
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB/9IGsC/42OQQ6CMBBFr0K6tqS0WFpX3sO4KGWQGqDaAaIh3
 N0CGxcu3Ezykp/3ZiYIwQGSUzKTAJND5/sI+SEhtjH9DairIhPOuGSK5RRtA9U4uJaW3uNA6wD
 PEXr7pnFeta6/UQWyrLlQhckNiaJHgNq9tsjlujOO5R3ssJrXReNw8OG9fTHxdbcHNVP/BCdOG
 eVHkXFTZEJqffaI6XM0rfVdl8ZD1u4kvsxc/2UW0SxVBZnUuVa2+GFeluUD7VLhOkcBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=5448;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=bBrfpA2toKlJtU0XowBJBMwPiiFPx1c5Y9oHZW3NpXc=;
 b=H4SPSHFxAFvFmu3Kow43/QL8K9CnQL8vpKu7z98xUQ6hDgB9YtnRjyupACgi4Fzh/PLu0E/1G
 timCKau3NitBUB6SbaXjVbU/lNMvlVcAn9CDe8ji6P9sJF62JJkVwuu
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXz1vR2/y7vMyG
 uBPxH8eJgu7jvJHfA06g/icqPMH+OweFCsQAbtx6wViWpzYqWn5i5GsnWfNSpS/5KFcySBHAHc6
 dRPnqBUJ0f2bW5c0e+cK6VAdW/9EAb8=
X-Proofpoint-GUID: -DbkHd-qGI8onlbCYHoRk8csJyiEEPbs
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20fd34 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: -DbkHd-qGI8onlbCYHoRk8csJyiEEPbs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXwWrsPuR1MXgI
 vx3sYWU+FgZhzzirpiSh1B8+slitkP61xBs3dZ9BM9kEjq2tG+ElqdNx9vmVI2rU2NH7wGm9oPz
 nNFVy4e1jqMmhpzsrY8lj8ln3stcHCS8QWx10Mk+9H2a7Br7f6KuilT17fszzVlz8vcPnHtnIdF
 Vk1P/2lSLKlzy4yw9R+nDudPMRv3pZ7IOe8reGzwPY7lhEwUtCSyaCU2kQYKOBevWo0K6zA6W4l
 2nox1QeqCK6PwtEpsAXQ1kvLhTfD0bTbxFUdcr3tlkEHL6Rc/XKfBvgsIFpDgAsayhqoNv/QVK3
 Dgo5g/V/WjvcrNSXHMvf8DCBo/CP3oM6csbl9nWavC8X/cMto9QNj0UDruiEPM72NLpm0gi5ZqP
 l1dp19lFq5Nf8EPEJ6d05hGCr8B00+7NcwhzawzVkOKQLPfAnNLM8oQmslrT9bagV+lHOsve0Nn
 QRvRYILQjeqd+fIEWrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

Schedutil's ability to reach boost frequencies depends on the policy
maximum, which caps the target frequency, and the per-CPU capacity
frequency reference, which anchors the utilization-to-frequency mapping.
CPU capacity normalization must also be reflected in cpufreq pressure.

This series addresses three related issues:

1. Disabling boost can leave the policy maximum at the boost ceiling
   because cpuinfo.max_freq is only allowed to increase. Cache the
   highest non-boost and boost frequencies after each successful table
   validation, including policy reinitialization, and use these limits
   for the boost QoS request. Enabling boost uses the higher of the two
   limits; disabling it restores the non-boost limit. Preserve the
   cpuinfo.max_freq fallback when no boost entries are present and the
   boost ceiling for tables containing only boost entries. This is not
   a schedutil only issue.

2. When boost is disabled at policy creation, the capacity frequency
   reference can be seeded with only the non-boost maximum. Seed it with
   the higher of cpuinfo.max_freq and the cached max_boost_freq so that
   enabling boost later lets schedutil target boost frequencies.

3. On DT systems, policies initialized before final CPU capacity
   normalization can retain pressure calculated with the old capacities.
   Refresh cpufreq pressure for all active policies after normalization.

The current implementation (v4) falls back to the ideas in v2, with better
implementation details after discussions in v3.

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

\# echo 1 > boost
\# cat policy6/stats/time_in_state
355200 36958
4454400 650
4588800 0
4723200 0
\#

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
 drivers/cpufreq/cpufreq.c    | 38 +++++++++++++++++++++++++++++++++++++-
 drivers/cpufreq/freq_table.c | 20 ++++++++++++++++++++
 include/linux/cpufreq.h      |  5 +++++
 4 files changed, 71 insertions(+), 2 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260804-schedutil-boost-frequency-handling-8e6bf2387a4a

Best regards,
-- 
Ananthu C V <ananthu.cv@oss.qualcomm.com>

