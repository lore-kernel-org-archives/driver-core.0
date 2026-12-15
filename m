Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357751;
	b=MW3AbRWoDA6aB+KhYELCVCosckhvbWXn8gxOUWSwF4TXPn+WCZMfUSdjtRJp4ZeTBwRL
	 4Gs0zIC2s96grn9sIqbtE4A6lPT++Li7s177/p5MAEYc9x4djrIXFAVHFDZ3CkVqsZJf5
	 tWu/3uVspKb975NtB0FzNPyHdEu5bbcnQLzLtWyVmIZMwc8DBFnDL/s08WKXAcOiqpkyo
	 8a30qV/6BD1aJsnic4UKcmSyQ5VFbdF3Cbn4hecH028pM4VTlJWyO3a4yocdENjJOprQq
	 UZsiMJLnYTUdw6OCRrnbWQZPfcujY2j2XIwop9CbLOHB/pZyZ2BkyoQ61qzzGnE9Zpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357751;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=sSE/KRvu4bjie9Dl3YuKGfaXmnXB6yeOlOWt6GBAyt8=;
	b=0fH6pA1PShV/sPdV8WdcrQbM9e/h6FUuX2t7YzhWO7io8iSaQoUSiwuAnvLVcKzFzeDo
	 fCB0DjVCFxGUoncabFH9/ZcQR7Nyh3sKW38ONO0E5Qg7LavHLJY+xUJaBJcaguESb8fzg
	 XsOl2USZEWNX9nj/wR/fCTnlrUZezEluYL/wsMMoBEqIn6iOnRcYYlp/3mERqBW66o3cR
	 cw7pRVIkpwG3kI8Chv7tVkM5axUc+lkFY4H/glvMLHefzumKbwFYJfQ29+GbHZhrcixTk
	 VnYRolmmQYuW/K+fEEnm5lXDnlnEQJ/5hPXl0xWBr79OnyoaKtMGYAGh99u98aR31YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eWDxh6x0;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D78F0606A324
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 18:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78F0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eWDxh6x0
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 7146420B716C; Tue, 15 Dec 2026 10:02:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7146420B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797357737;
	bh=sSE/KRvu4bjie9Dl3YuKGfaXmnXB6yeOlOWt6GBAyt8=;
	h=From:To:Cc:Subject:Date:From;
	b=eWDxh6x0R5zHS50671Rlhg+vcQwORu4BkwOY4NNJYPGHBBKvPn//OMTP5ltD+eRj/
	 mHHIiCTRuUA7PcssosGSZE07I5JTj7aOhqFCnAsD8z3RJ+PlYz+WLPsA0WFxL8Z70l
	 87kVScc7bdOTMkqHASsYIrMGVRM7m6uMH/KDn9bQ=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev
Cc: ssengar@microsoft.com,
	srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com,
	epetron@amazon.de,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH] cacheinfo: Update the data slice and LLC sizes once at boot
Date: Tue, 15 Dec 2026 10:02:07 -0800
Message-ID: <20261215180206.2250996-2-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5338; h=from:subject; bh=ze1ASgWe+3s+PIiCNODDhpPPXFKruJZrVlXhnTRtgPU=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLIVG+a5JTck2Hca7Cy7WXrzduqBqqKFHSurd0/XvevJy/tP oGxeRykLgxgHg6yYIkvfyqwzHbX/i4NOzfKEmcPKBDKEgYtTACZySZXhv3dUycTCHWwnzn12i/+08u 7b0lNrN0ufvuUwvzL+ROoKEUZGhq9enw9f1F8y6QBP7L7QZb2+ipPnmm7dbBfR0LXqTLm4Ih8A
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

Commit 5cec4eb7fad6 ("mm and cache_info: remove unnecessary CPU cache
info update") made cacheinfo_cpu_online() recompute the data cache
slice size of all the CPUs that share the LLC with the CPU coming
online, and call setup_pcp_cacheinfo() for each of them, which updates
PCPF_FREE_HIGH_BATCH in the PCP of every populated zone. And
commit 3cb0243767fd ("sched/cache: Refresh LLC capacity across CPU
hotplug, to fix capacity underestimation bug") made it recompute the
LLC size of their sched domains as well.

After boot that's needed, because a CPU going online or offline
changes the LLC shared_cpu_map of its siblings. But at boot,
cacheinfo_sysfs_init() runs the online callback for all CPUs one after
the other, so each CPU is updated again for every CPU that is added to
its LLC, and only the last update counts. On a Hyper-V guest with 640
vCPUs on AMD EPYC 9965, with 32 CPUs per L3 and 12 populated zones,
that's 640 * 32 * 12 = 245760 PCP updates, each taking the pcp lock,
and 640 * 32 = 20480 LLC size updates, where 7680 and 640 would do.

So skip these updates while cacheinfo_sysfs_init() adds the CPUs, and
update each online CPU once after all of them have been added. Until
then, PCPF_FREE_HIGH_BATCH and the LLC size of the sched domains keep
the values they had before cacheinfo_sysfs_init() ran. If adding a CPU
fails and the CPUs added before it are removed again, skip the updates
there as well, so the values are left alone rather than computed from
partly torn down LLC maps.

The CPU hotplug lock is held across both steps, so no CPU can come or
go in between. Memory hotplug only takes that lock for read, though.
It can change pcp->batch, which PCPF_FREE_HIGH_BATCH depends on as
well, and it frees the pagesets of a zone when it offlines all of the
zone's memory. So also keep memory hotplug out while the PCPs are
updated, as CPU hotplug does after boot by holding the CPU hotplug
lock for write. CPUs brought online after boot are handled as before.

On that guest, cacheinfo_sysfs_init() takes 245 ms instead of 298 ms
at boot (mean of 3 boots each).

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 drivers/base/cacheinfo.c | 49 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 7a47a392568a..938e160cc3c0 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -15,6 +15,7 @@
 #include <linux/cpu.h>
 #include <linux/device.h>
 #include <linux/init.h>
+#include <linux/memory_hotplug.h>
 #include <linux/of.h>
 #include <linux/sched.h>
 #include <linux/sched/topology.h>
@@ -1030,6 +1031,16 @@ static void update_per_cpu_data_slice_size(bool cpu_online, unsigned int cpu,
 	}
 }
 
+/*
+ * Set while cacheinfo_sysfs_init() adds the CPUs that are online at boot,
+ * and while it removes them again if adding one of them fails. Adding or
+ * removing a CPU can change the LLC shared_cpu_map of the CPUs that share
+ * its LLC, so rather than updating their data slice size and the LLC size
+ * of their sched domain each time, cacheinfo_sysfs_init() updates all the
+ * CPUs once at the end.
+ */
+static bool cacheinfo_boot_setup __ro_after_init;
+
 static int cacheinfo_cpu_online(unsigned int cpu)
 {
 	int rc = detect_cache_attributes(cpu);
@@ -1040,7 +1051,8 @@ static int cacheinfo_cpu_online(unsigned int cpu)
 	rc = cache_add_dev(cpu);
 	if (rc)
 		goto err;
-	if (cpu_map_shared_cache(true, cpu, &cpu_map)) {
+	if (!cacheinfo_boot_setup &&
+	    cpu_map_shared_cache(true, cpu, &cpu_map)) {
 		update_per_cpu_data_slice_size(true, cpu, cpu_map);
 		sched_update_llc_bytes(cpu_map);
 	}
@@ -1060,7 +1072,7 @@ static int cacheinfo_cpu_pre_down(unsigned int cpu)
 		cpu_cache_sysfs_exit(cpu);
 
 	free_cache_attributes(cpu);
-	if (nr_shared > 1) {
+	if (nr_shared > 1 && !cacheinfo_boot_setup) {
 		update_per_cpu_data_slice_size(false, cpu, cpu_map);
 		sched_update_llc_bytes(cpu_map);
 	}
@@ -1070,8 +1082,35 @@ static int cacheinfo_cpu_pre_down(unsigned int cpu)
 
 static int __init cacheinfo_sysfs_init(void)
 {
-	return cpuhp_setup_state(CPUHP_AP_BASE_CACHEINFO_ONLINE,
-				 "base/cacheinfo:online",
-				 cacheinfo_cpu_online, cacheinfo_cpu_pre_down);
+	unsigned int cpu;
+	int ret;
+
+	cpus_read_lock();
+	cacheinfo_boot_setup = true;
+	ret = cpuhp_setup_state_cpuslocked(CPUHP_AP_BASE_CACHEINFO_ONLINE,
+					   "base/cacheinfo:online",
+					   cacheinfo_cpu_online,
+					   cacheinfo_cpu_pre_down);
+	cacheinfo_boot_setup = false;
+	if (ret)
+		goto out;
+
+	/*
+	 * Memory hotplug can change pcp->batch, which PCPF_FREE_HIGH_BATCH
+	 * depends on, too, and it frees the pagesets of a zone when it
+	 * offlines all of its memory. When a CPU comes online later, the CPU
+	 * hotplug lock is held for write, which keeps memory hotplug out.
+	 * Here it's only held for read, so keep memory hotplug out explicitly.
+	 */
+	get_online_mems();
+	for_each_online_cpu(cpu) {
+		update_per_cpu_data_slice_size_cpu(cpu);
+		setup_pcp_cacheinfo(cpu);
+	}
+	put_online_mems();
+	sched_update_llc_bytes(cpu_online_mask);
+out:
+	cpus_read_unlock();
+	return ret;
 }
 device_initcall(cacheinfo_sysfs_init);
-- 
2.43.0

