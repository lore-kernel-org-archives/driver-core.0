Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825811;
	b=shHa8/v8PxionBIBq/L/KS7er/5wXdZ6gvZdx2+9DJFPHaRP/3qJp+qx2C/Uqk0tQdKt
	 Jgj3Rw6K6a/3TOr3h8gXgLTHQk3NNjvFune1u+vNOg/Apxfsgk7DhLIPLO0RJKcul7Xy8
	 FLAWSg/gp+w1W0QNyE5QhTYYUOlXsihoH0Ujo7LgseqjCJlw33kYvSLsbHnIBCVGVGC8o
	 4hNkGuathuFfxifB9un8iy91tQVw4gDxE+sP5jgbnyrwSi4eXJX7xEZc6zVDWsHhTrY0T
	 lJwEe7jedShRadUt8mihFFHT4lBFTuhp3H31XLdN0H6dYpQlBoD2V+QT4xHbt/2BkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e6pJt9j8RjAR8tqpvcgxk0S25tRSJuEWBlFiThDCSdw=;
	b=nv8lwFp97iNr1D3D+l6LppcKfdxHLTmkc4Gc1eVrjcGxkZpRjdMdEZ52o7DmES8TmK7Y
	 zrZKdY5pfnI39tQejyZqMwDugdhZrDMkg9pcnTqFZywQLL4J7xYyiy0m0WFuyEtd4iAsa
	 eBRNw3dfMIUGuV9Ka5sGDi0fSxkn8KwW9oFJemwekFD+WXXB+DAlogR3R/crc+2rwThlg
	 O7fLHWsV4+DvfBmihL/zb9lbJ/M5Uvoyzt1OIl5jCh54aHTRShObVJASNQq+byGUXXSHD
	 jtO2xr9nhrGDBW7NK59+NPup6RdJ9/Z6q+31NL/8f9uxpWGEk3B853Vu7apNo4qXvTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TiwDGvgv;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE27606A32F
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 14:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TiwDGvgv
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUFZs3502957;
	Wed, 9 Dec 2026 14:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=e6pJt9j8RjAR8tqpv
	cgxk0S25tRSJuEWBlFiThDCSdw=; b=TiwDGvgvUlRTMyftu1EbvyksT/1lZWIsQ
	7HXHKyjsWwHI9ITYKQks4yU9jf8RHrA7ke1MbJJxKGD/eZc+vTcnVX8NfEbz8TqQ
	tiLH++QhQwJ9vJ6mb1X55IpEKAbZp+pYKuhfTQ7IdVlQ3FyYRl1cUtruu/CQfMTv
	ONzrCbH2cZ96Sk24MQHso9IV4QCrn13jynoYApgEiHjZ33a8U4Dtk0KhrsjN/xzw
	sAENPil+nu5od3IolE+8py5Z7DZKyXrWUsxdWant0hG8qu4RGjmnFE0KKZcQMbtg
	DLC+eU4nLLE8upZYJ8j4ZNRYD4M0ZhC4s6R5vRbpHX/Sqpaq0XTFQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab440cr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYKTr2500670;
	Wed, 9 Dec 2026 14:16:33 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehf2hv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EGWBm32768766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:16:32 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4BAC258056;
	Wed,  9 Dec 2026 14:16:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7444858063;
	Wed,  9 Dec 2026 14:16:24 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.27.209])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:16:24 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com
Subject: [PATCH v3 4/6] powerpc: Set CPU device OF node before generic cacheinfo setup
Date: Wed,  9 Dec 2026 19:45:42 +0530
Message-ID: <20261209141544.388107-5-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209141544.388107-1-sshegde@linux.ibm.com>
References: <20261209141544.388107-1-sshegde@linux.ibm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX8IExBZ5sn84/
 o6dZRg/4luFvPIqGjMrRxGcjWKdlONHSMtmOzWSoHH8c2PwnV8Wjz0LGXegrfKARapxP8l7lwSO
 TeSzUnHKPNzPsQX9eiS/e/ipLYTGCIVf4tDBRXxCHxfbm3n95ouVkUOLj2cusmh3SGTugOezjZ9
 vxXZsSKHRBpuhPcjajbF+LEVODKkiJfzidlCZa0gJ1N1G/UqzpD9PpYq4TDEOarjGQ0D6xLwSr+
 HF/6Bq4H+Ocs0/yXXa843dAK53/WdjSs3Bizq4DOOnvV+VgbNR9+xqcX1ab4Sh06oq8SvM+zcBz
 t1IyprUEw9Vd/+jnZOPCQJjqWrF55jZzADzF4g7qOsq6dT8dYOOReuUNVxlsT4GJnfG8QI/d0Au
 9YqmM4l0ubLguIF2IpvEK0Lqfj8ZwkMyQQONhDSZtZXH0DVhzcMLErLoqIatdHQGguEjL2aA7ZO
 ysxc7X+xg4mB75COR8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfXw2vVgGW/GFiE
 HBoJHXgUEfT6h1vpytqRzu0sEpD+XMBMImx5jCmWEbUff/PmALIylgHASBq3Khb72tL9jlX2sUa
 2HjdaclKnKehTuLpmVL4sG+uQ1TMR/U=
X-Proofpoint-GUID: uXsbkyojvRtQZn5nIUvCf1iXg8QvU6pV
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1962c3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=RzFZDwp2gVegz1mN6woA:9
X-Proofpoint-ORIG-GUID: k-8m7Qk7AtyY5q34mpolthFtYWttmHXR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052

PowerPC currently associates a CPU device with its device-tree node from
register_cpu_online(), which runs in the CPUHP_AP_ONLINE_DYN range.

Generic cacheinfo runs earlier at CPUHP_AP_BASE_CACHEINFO_ONLINE. For a
CPU added through pSeries DLPAR, the CPU device already exists but its
of_node is still NULL. Consequently, of_cpu_device_node_get() cannot find
the CPU node and generic cacheinfo prevents the CPU from coming online.

Add an explicit PowerPC CPU hotplug state immediately before
CPUHP_AP_BASE_CACHEINFO_ONLINE and move the CPU-device OF-node association
there. Keep the remaining PowerPC sysfs setup at its existing dynamic
state.

This also provides the correct teardown ordering: generic cacheinfo is
removed before PowerPC releases the CPU device's OF-node referrence.

Always refresh the dev->of_node on online. This helps to avoid any stale
referrence on previous offlined CPU and toggled with DLPAR with new
firmware node.

Assisted-by: LLM
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/sysfs.c | 59 +++++++++++++++++++++++++++++++++----
 include/linux/cpuhotplug.h  |  1 +
 2 files changed, 54 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/sysfs.c b/arch/powerpc/kernel/sysfs.c
index 2100c5e2c821..4e060028fa8b 100644
--- a/arch/powerpc/kernel/sysfs.c
+++ b/arch/powerpc/kernel/sysfs.c
@@ -834,6 +834,48 @@ static void remove_idle_spurr_file(struct device *s)
 #define remove_idle_spurr_file(s)
 #endif /* CONFIG_PPC_PSERIES */
 
+static int register_cpu_of_node(unsigned int cpu)
+{
+	struct device *dev = get_cpu_device(cpu);
+	struct device_node *np;
+
+	if (!dev)
+		return -ENODEV;
+
+	/*
+	 * CPUs present at boot already hold of_node referrence from
+	 * register_cpu(). DLPAR-added CPUs may not have
+	 * the of_node associated with the CPU device yet.
+	 * Also a previously offline CPU may hold older device node
+	 * referrence. So always check and correct the of_node referrence.
+	 */
+	np = of_get_cpu_node(cpu, NULL);
+	if (!np)
+		return -ENOENT;
+
+	if (dev->of_node != np) {
+		of_node_put(dev->of_node);
+		dev->of_node = np;
+	} else {
+		of_node_put(np);
+	}
+
+	return 0;
+}
+
+static int unregister_cpu_of_node(unsigned int cpu)
+{
+	struct device *dev = get_cpu_device(cpu);
+
+	if (!dev)
+		return 0;
+
+	of_node_put(dev->of_node);
+	dev->of_node = NULL;
+
+	return 0;
+}
+
 static int register_cpu_online(unsigned int cpu)
 {
 	struct cpu *c = &per_cpu(cpu_devices, cpu);
@@ -841,10 +883,6 @@ static int register_cpu_online(unsigned int cpu)
 	struct device_attribute *attrs, *pmc_attrs;
 	int i, nattrs;
 
-	/* For cpus present at boot a reference was already grabbed in register_cpu() */
-	if (!s->of_node)
-		s->of_node = of_get_cpu_node(cpu, NULL);
-
 #ifdef CONFIG_PPC64
 	if (cpu_has_feature(CPU_FTR_SMT))
 		device_create_file(s, &dev_attr_smt_snooze_delay);
@@ -1025,8 +1063,6 @@ static int unregister_cpu_online(unsigned int cpu)
 	}
 #endif
 	cacheinfo_cpu_offline(cpu);
-	of_node_put(s->of_node);
-	s->of_node = NULL;
 	return 0;
 }
 #else /* !CONFIG_HOTPLUG_CPU */
@@ -1173,6 +1209,17 @@ static int __init topology_init(void)
 			device_create_file(&c->dev, &dev_attr_physical_id);
 		}
 	}
+
+	/*
+	 * This must precede generic cacheinfo so
+	 * of_cpu_device_node_get() can use cpu_dev->of_node.
+	 */
+	r = cpuhp_setup_state_nocalls(CPUHP_AP_POWERPC_OF_NODE_ONLINE,
+				      "powerpc/of_node:online",
+				      register_cpu_of_node,
+				      unregister_cpu_of_node);
+	WARN_ON(r < 0);
+
 	r = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "powerpc/topology:online",
 			      register_cpu_online, unregister_cpu_online);
 	WARN_ON(r < 0);
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..617ad3cde57f 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -231,6 +231,7 @@ enum cpuhp_state {
 	CPUHP_AP_RANDOM_ONLINE,
 	CPUHP_AP_RCUTREE_ONLINE,
 	CPUHP_AP_KTHREADS_ONLINE,
+	CPUHP_AP_POWERPC_OF_NODE_ONLINE,
 	CPUHP_AP_BASE_CACHEINFO_ONLINE,
 	CPUHP_AP_ONLINE_DYN,
 	CPUHP_AP_ONLINE_DYN_END		= CPUHP_AP_ONLINE_DYN + 40,
-- 
2.52.0

