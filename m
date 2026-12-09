Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825800;
	b=5aGutw2wbStsf8lZY1NWBE9wXMejawVAuLwjZ986+MkX54uFYMBPHfoQ2DQ12ImUDSEa
	 1ZkhX6J2esCl7pIwa1zNT6GPUxciGNILx2m67SlxFRqnLIsoZ1EHgE2XzAstYWBfhqMhR
	 70ZwDFnJasJ5LDzEBf+tlcSMdrfGaQHt2jbT9XGhW/PBWMccGbJXTbAQsyXwV202V33iT
	 NHbaqGG0z+6+rcTA5OeN4i3tZITdr+lkmnztNkm7TDeOtxOK7+ELuPmMI5Fl0sNLOiDgD
	 ybf5JrByNpEQP0WVR7WLHy/c9bZ+BD7ObDY9Q6lQhkyxCbEE+J+psYANBiDz3L6W9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TFIpfPTohk2D4ObqyljG42Ko+JEhZRupr2cza6ztiWw=;
	b=RqyczYy+1H9u50h4qUxtd4Ryo7m1RomZT0NWkeOphGX3ugfATHIMZ/OaHLVrYRjdmmyl
	 8qX1UPfwTMGE0owkT35qhQLim+75IyxKqxZ1yPurid+crSw+ei4EZutjukJJVAl3DCeAf
	 0TFx5Hy429kKgzJ64YfTY99SbrjDOVptDm2gxRZedzr2rI09tiyvYX0duMaO6UosLt0Bg
	 Ah/+FZWk6SFyjzjH9Yf+10CRnhJFrQruXLXezJZwfOiD7g0nhWI/e7iks+vwD1SPphTk+
	 ZU4iRt3Efk9tHiBPdjqfhoMqIYGhnuUnRVSg68PBiiIfEJ4EtEpfmmCzjqqGlejWDGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CUzWeXkM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F3F606A339
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 14:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F3F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CUzWeXkM
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUKeP1844788;
	Wed, 9 Dec 2026 14:16:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TFIpfPTohk2D4Obqy
	ljG42Ko+JEhZRupr2cza6ztiWw=; b=CUzWeXkMKuw7eYmx3AsE2Yzx40x6JRs19
	AAWfyTTTjlCdDO8le+UkKw6TcjLAOP6XKEf2zkmfqol6WOi2tF+autqHEd3jeU/Y
	lAqR5Y4sHqH0fnnWmQEmadP0zl7jB5t+LxRN6WWb+kAtqfBBQCSf408nJZaB7YCp
	G/aX/LsDDqPfl1HF+d39q92OBG1OS/FB/D2eLXiBwK5uOXacqXiysSSz5VO13cjJ
	rWLqxR9zmWaMYqy2IjbjtMgx9jznp9mF2zB3PcTHuy4YaSZwZcysmxt2RA2q52n6
	iiOKUwj65fvw/xQVuDLaUmsaPAI7c3SX3RzWQY8Z06yGzwxSeRrRw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qv0xs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:26 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYRfj1413900;
	Wed, 9 Dec 2026 14:16:25 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6n4a1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EGNVm37945848
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:16:24 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C28D658067;
	Wed,  9 Dec 2026 14:16:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D915858065;
	Wed,  9 Dec 2026 14:16:16 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.27.209])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:16:16 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com
Subject: [PATCH v3 3/6] cacheinfo: Add firmware topology replacement helpers
Date: Wed,  9 Dec 2026 19:45:41 +0530
Message-ID: <20261209141544.388107-4-sshegde@linux.ibm.com>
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
X-Proofpoint-GUID: DnZ4Wte4YvC4CRYHWMGrrhDRycjaiMUH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX+QcIbGJNCk84
 mhCTRsu9LhPavaeq3mqMbjBPemUpD1b5GhtGHqIMxZOxxBNTiq5xUXsxOGx1+ZKAiqXB4rkmlbN
 RdXZyGicJQ3VHwHSblzDobCgcWB5zZ+sNMeRQHdUhhSTeO8uKMR0MpgDghmFerdmF6eUysyaozx
 Lm1aEc2pe5yR2iUFQGgEu8LXlN6WLBBEX8blu617l2KDX0m/Eie60m+/IK0w5+Ehq2KovzBCuH0
 i8A3JVGOL8MKKFazF/GjYxI+OtScTfb/ixwnEj8cb3QqNOCj/Z0Ey9Mw6wWD/7+Wkmkq1702yNU
 eRd2OIfzJTQ53a85BGqkSF/RQXZq6AD/VPR5vGMiAWC7fnjaC11yf4tYKcbk+ljh/vO/FqvU1la
 06fKJHCzmkUHyNXdrXsfULkpEIMR5ffUreB3qcf6qekRMd6rUPTB3V9usWAnRBJWh4o85RxbEMI
 QUCSBGzjzGReZZliv1A==
X-Proofpoint-ORIG-GUID: LHsPhewFH0bSs_umnAaeqFaGLJ0EgeTS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX5uXhYA8uE6UH
 HGQ+YGE0VeGjv7oP9marRKAgV77H7wAWW0m77IIAmkqLKqwpKCROI7GHVxVXtCPbkJfgz0dxfER
 RP9ZIAK65kiYqTzxDl6IZd+qk3kmpJ8=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1962bb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=rSIkQzNedsi14obMgc0A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052

Generic cacheinfo normally retains cache leaves when a CPU is taken offline.
This permits the information to be reused when the CPU is brought online again
and the firmware topology has not changed.

Some platforms can instead detach or replace the firmware nodes referenced by
the retained leaves. Retaining cacheinfo in that case also retains stale
firmware tokens, cache IDs and cache properties.

Add cacheinfo_invalidate_cpu() to discard retained cacheinfo for DLPAR CPU
remove which is to be called after normal cacheinfo CPU hotplug teardown
completed and before its firmware nodes are detached.

Also add cacheinfo_teardown_all() and cacheinfo_rebuild_all() for platforms
that replace the complete firmware cache topology while CPUs remain online.

The destructive helpers require the CPU hotplug lock to be held. Platform
code that replaces firmware topology must hold CPU hotplug write lock
for cache updates. This excludes readers protected by cpus_read_lock()
while the per-CPU leaf arrays are freed and rebuilt.

If rebuilding any online CPU fails, remove the hierarchy already rebuilt
for rebuilt CPUs, discard any partially initialized state and clear the
cacheinfo-derived scheduler and page-allocator state. This is better than
leaving inconsistent state. However if an any CPU is onlined later
belonging that cpu_map, then values may remain inflated until next full
rebuild.

Assisted-by: LLM
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 drivers/base/cacheinfo.c  | 125 ++++++++++++++++++++++++++++++++++++++
 include/linux/cacheinfo.h |   3 +
 2 files changed, 128 insertions(+)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 4a23377e9312..cbeb4805ef19 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -1120,6 +1120,131 @@ static int cacheinfo_cpu_pre_down(unsigned int cpu)
 	return 0;
 }
 
+/*
+ * Clear the cached values before destroying the info_list.
+ * The CPU must have completed cacheinfo_cpu_pre_down()
+ *
+ * Freeing info_list also discards retained firmware tokens, cache IDs
+ * and cache properties. A subsequent online operation must discover
+ * cacheinfo from the current firmware topology.
+ */
+static void cacheinfo_reset_cpu(unsigned int cpu)
+{
+	struct cpu_cacheinfo *ci = ci_cacheinfo(cpu);
+
+	ci->num_levels = 0;
+	ci->num_leaves = 0;
+	ci->per_cpu_data_slice_size = 0;
+	ci->cpu_map_populated = false;
+	ci->early_ci_levels = false;
+
+	kfree(ci->info_list);
+	ci->info_list = NULL;
+}
+
+/*
+ * Discard retained cacheinfo for an offline CPU before detaching firmware
+ * nodes referenced by its cache leaves.
+ *
+ * The CPU must have completed cacheinfo_cpu_pre_down(), so its cache devices
+ * and sharing-map membership are no longer present. The caller must hold the
+ * CPU hotplug write lock.
+ */
+void cacheinfo_invalidate_cpu(unsigned int cpu)
+{
+	lockdep_assert_cpus_held();
+
+	if (WARN_ON_ONCE(cpu_online(cpu)))
+		return;
+
+	cacheinfo_reset_cpu(cpu);
+	setup_pcp_cacheinfo(cpu);
+}
+
+/*
+ * Remove cacheinfo before replacing the complete firmware cache topology.
+ * The caller must hold the CPU hotplug write lock to stop any concurrent
+ * readers for cacheinfo.
+ */
+void cacheinfo_teardown_all(void)
+{
+	unsigned int cpu;
+
+	lockdep_assert_cpus_held();
+
+	for_each_online_cpu(cpu) {
+		if (!ci_cacheinfo(cpu)->info_list)
+			continue;
+
+		cacheinfo_cpu_pre_down(cpu);
+	}
+
+	/* Offline CPUs may retain leaves allocated while previously online. */
+	for_each_possible_cpu(cpu)
+		cacheinfo_reset_cpu(cpu);
+
+	/*
+	 * Clear all derived state after removing the complete hierarchy.
+	 * Corresponding cacheinfo_rebuild_all will build those states.
+	 */
+	for_each_online_cpu(cpu)
+		setup_pcp_cacheinfo(cpu);
+
+	sched_update_llc_bytes(cpu_online_mask);
+}
+
+/*
+ * Rebuild cacheinfo after replacing the complete firmware cache topology.
+ * The caller must hold the CPU hotplug write lock.
+ */
+int cacheinfo_rebuild_all(void)
+{
+	unsigned int cpu, failed_cpu;
+	cpumask_var_t rebuilt;
+	int ret;
+
+	lockdep_assert_cpus_held();
+
+	if (!zalloc_cpumask_var(&rebuilt, GFP_KERNEL))
+		return -ENOMEM;
+
+	for_each_online_cpu(cpu) {
+		ret = cacheinfo_cpu_online(cpu);
+		if (ret) {
+			failed_cpu = cpu;
+			pr_err("cache creation failed for CPU: %d ret: %d\n",
+			       failed_cpu, ret);
+			goto rollback;
+		}
+
+		cpumask_set_cpu(cpu, rebuilt);
+	}
+
+	free_cpumask_var(rebuilt);
+	return 0;
+
+rollback:
+	/*
+	 * Remove active state only for CPUs that completed the online path.
+	 * Then discard all allocations, including partial failed-CPU state.
+	 */
+	pr_err("clearing cache entries for CPUs: %*pbl\n", cpumask_pr_args(rebuilt));
+	for_each_cpu(cpu, rebuilt) {
+		cacheinfo_cpu_pre_down(cpu);
+		cacheinfo_reset_cpu(cpu);
+	}
+
+	cacheinfo_reset_cpu(failed_cpu);
+
+	/* Clear all derived states */
+	for_each_online_cpu(cpu)
+		setup_pcp_cacheinfo(cpu);
+
+	sched_update_llc_bytes(cpu_online_mask);
+	free_cpumask_var(rebuilt);
+	return ret;
+}
+
 static int __init cacheinfo_sysfs_init(void)
 {
 	return cpuhp_setup_state(CPUHP_AP_BASE_CACHEINFO_ONLINE,
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index d3557a1b464b..2892df92fc24 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -94,6 +94,9 @@ struct cacheinfo *get_cpu_cacheinfo_llc(unsigned int cpu);
 int fetch_cache_info(unsigned int cpu);
 int detect_cache_attributes(unsigned int cpu);
 int cacheinfo_get_arch_id(unsigned int cpu, unsigned int level, unsigned int *id);
+void cacheinfo_invalidate_cpu(unsigned int cpu);
+void cacheinfo_teardown_all(void);
+int cacheinfo_rebuild_all(void);
 #ifndef CONFIG_ACPI_PPTT
 /*
  * acpi_get_cache_info() is only called on ACPI enabled
-- 
2.52.0

