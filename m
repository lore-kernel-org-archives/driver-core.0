Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442889;
	b=0bagUJQ8RQ2FxOjC9Pw0EKb93aaKV+3zGiQmSKQudZICu1lck1GRiyyJl8gJl5woH1Kf
	 kvRqubyJx+BMQPYNY5PEYx1s6uvtUHrmWTGtVsHRBKZX7z9eE5DRBNkNbm6+eZjMNbyH/
	 3G//0b4+UXLNuNS/h/kNqCgbCPaRbfBIXI5qe98zhpgU93MA0pwhqRcrcbukQqxYbvwPY
	 bZoluBbgqGdp9R2+rqJDini/LIn68/LEuIdvFVm7f6rKm26hWqFrCFInHgL+jjWwOGkBh
	 7vhIZW0zL9up8/ueLiVYJs3Q9XF0STDYRf+wvTpwGxVJ9mc05tdES2mbrrY5fNEqzuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=V65mOR99V5rAL7FGfzEN4pWHXvNzQVKCVy/o1RyC5fQ=;
	b=TPhbDn9bCSAusZ9Rrj9t5uySvMzwyv0+k4dncwtd+RwwU5/WuZq3TPFMUEoAvhCWwbJq
	 NWW1YbCAJJ/elV2jTGrUByrdgMTJEqHpu+YXKjeu+n1jMHmvmRISyP9c56dArrR1qZ9R7
	 U8EKxE93X2JGj3tVJ+w8+AkgaZvSyslBCbygQP7/3+CpfEd8vMx6H/zPDN2PSdHHm4l64
	 nuioxHMOKoc4kh6Cdoy4dKNPx5xAjPTcX9Qo3D7eD9zaRDLV7woJki/BGofed9zD6Bzhz
	 yYezyPTLKOS2TU40saSJxZ7hc3tIM3geth3VHI6G3lY18U4X0tHuKsDN/kfwvKoj03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=av638oUM;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1B3606A320
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 17:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1B3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=av638oUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442889; x=1828978889;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V65mOR99V5rAL7FGfzEN4pWHXvNzQVKCVy/o1RyC5fQ=;
  b=av638oUMiQ9RpQaH1YUiWXipoVMJjq7LQ8emEIOUTI2eQQU+Ig1N9VxH
   3uFT9/APuvGfwGUZG/aZbejxI4aQMevvabgJq3YlG+Inv2qZi3oZca/dW
   +PNYjIbA60cohunRv6p01AErdWU4xF04gRzSv73doX1LGts2rzub+IH2I
   xXh0qRiSVUkFnCCHE4HbpaeJ+GvN8GA4U1BBM3ub4UOIOUCFnxyBtx3dT
   5kEG86MkmqXrnR2KaTb42CzFqz0WltJsn32yhJLsV+NHze3diq6/KEOki
   qLL5bKW9QPie2/+MKO6f4p3FFggTmVBCjZXjnVwLfLptmbrI2HRLDqufK
   w==;
X-CSE-ConnectionGUID: 8YS5bvZ+QCqJkShwzKwkJw==
X-CSE-MsgGUID: OsDtQosLSheoZ7TxxnbhUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551262"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551262"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:28 -0800
X-CSE-ConnectionGUID: JuFVuuIrTWy5RFtKjsP5Lw==
X-CSE-MsgGUID: 6gqUrypcRjqxXf8yFpuSYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517265"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:41:22 -0800
From: Adrian Hunter <adrian.hunter@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Julian Vetter <julian.vetter@vates.tech>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	"Vineeth Pillai (Google)" <vineeth@bitbyteword.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Andi Kleen <ak@linux.intel.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH V2 10/14] perf/x86/intel: Add perf_restore_processor_state()
Date: Wed, 16 Dec 2026 19:39:54 +0200
Message-ID: <20261216173958.102826-11-adrian.hunter@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216173958.102826-1-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606 - 4, Domiciled in Helsinki
Content-Transfer-Encoding: 8bit

restore_processor_state() calls perf_restore_debug_store() to restore
the boot CPU's DS area after S3, hibernation or kexec jump.  Intel PT
needs to reset per-CPU state there too, but that is an Intel PMU
implementation detail which should not be exposed directly to
arch/x86/power.

Add a single x86 perf hook, perf_restore_processor_state(), declared in
<asm/perf_event.h>, that restores all perf state lost across suspend and
resume, and call it instead.  For now it only invokes
perf_restore_debug_store(), which as a result no longer needs a public
declaration in <linux/perf_event.h>, and can be moved into the x86 perf
internals.

No functional change.

Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/core.c      | 10 ++++++++++
 arch/x86/events/perf_event.h      |  2 ++
 arch/x86/include/asm/perf_event.h |  3 +++
 arch/x86/power/cpu.c              |  3 ++-
 include/linux/perf_event.h        |  6 ------
 5 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index e752111f5ecd..c7c1bda59146 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -6578,6 +6578,16 @@ static void intel_pmu_cpu_starting(int cpu)
 	}
 }
 
+/*
+ * Restore the boot CPU's perf state after S3, hibernation or kexec jump.
+ * Unlike the other CPUs, it is not hotplugged, so intel_pmu_cpu_starting()
+ * is not run for it again.
+ */
+void perf_restore_processor_state(void)
+{
+	perf_restore_debug_store();
+}
+
 static void free_excl_cntrs(struct cpu_hw_events *cpuc)
 {
 	struct intel_excl_cntrs *c;
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index 20642560f965..9d129f97a42c 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -1867,6 +1867,8 @@ void init_debug_store_on_cpu(int cpu);
 
 void fini_debug_store_on_cpu(int cpu);
 
+void perf_restore_debug_store(void);
+
 void release_ds_buffers(void);
 
 void reserve_ds_buffers(void);
diff --git a/arch/x86/include/asm/perf_event.h b/arch/x86/include/asm/perf_event.h
index 5c92d43bbef8..49130b28a21a 100644
--- a/arch/x86/include/asm/perf_event.h
+++ b/arch/x86/include/asm/perf_event.h
@@ -828,6 +828,7 @@ struct x86_guest_pebs {
 extern struct perf_guest_switch_msr *perf_guest_get_msrs(int *nr,
 							 struct x86_guest_pebs *guest_pebs);
 extern void x86_perf_get_lbr(struct x86_pmu_lbr *lbr);
+extern void perf_restore_processor_state(void);
 #else
 struct perf_guest_switch_msr *perf_guest_get_msrs(int *nr,
 						  struct x86_guest_pebs *guest_pebs);
@@ -835,6 +836,8 @@ static inline void x86_perf_get_lbr(struct x86_pmu_lbr *lbr)
 {
 	memset(lbr, 0, sizeof(*lbr));
 }
+
+static inline void perf_restore_processor_state(void) { }
 #endif
 
 #ifdef CONFIG_CPU_SUP_INTEL
diff --git a/arch/x86/power/cpu.c b/arch/x86/power/cpu.c
index f44ebe2fe099..67782714dfe7 100644
--- a/arch/x86/power/cpu.c
+++ b/arch/x86/power/cpu.c
@@ -29,6 +29,7 @@
 #include <asm/microcode.h>
 #include <asm/msr.h>
 #include <asm/fred.h>
+#include <asm/perf_event.h>
 
 #ifdef CONFIG_X86_32
 __visible unsigned long saved_context_ebx;
@@ -278,7 +279,7 @@ static void notrace __restore_processor_state(struct saved_context *ctxt)
 	tsc_verify_tsc_adjust(true);
 	x86_platform.restore_sched_clock_state();
 	cache_bp_restore();
-	perf_restore_debug_store();
+	perf_restore_processor_state();
 
 	c = &cpu_data(smp_processor_id());
 	if (cpu_has(c, X86_FEATURE_MSR_IA32_FEAT_CTL))
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index 90d1189f4acb..9edaddef9af5 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -2060,12 +2060,6 @@ static inline int perf_allow_tracepoint(void)
 
 #endif /* !CONFIG_PERF_EVENTS */
 
-#if defined(CONFIG_PERF_EVENTS) && defined(CONFIG_CPU_SUP_INTEL)
-extern void perf_restore_debug_store(void);
-#else
-static inline void perf_restore_debug_store(void)			{ }
-#endif
-
 #define perf_output_put(handle, x)	perf_output_copy((handle), &(x), sizeof(x))
 
 struct perf_pmu_events_attr {
-- 
2.53.0

