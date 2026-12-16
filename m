Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442854;
	b=iYPIqmwATmRl0XLnlMZZ7G9AfcwLe3CSxQjbNwKWiapRu96xo5h7+t2nxMg0iAEcW4E8
	 lpa8BIjmYFN4b+4oRl+WRCqv1ymA0Es5ruE5t7jy/g6pDHhqU1maxExA4h+ZiQJFD8Ozj
	 vmfsUMO4onLzcF3KOeTWJEM48WMSbG5ReqEXvdhIsY9elZRWT3Yc7Dcv32WJl/uYvYk88
	 ycmwMf6mxnxHPR99pnjKp1Ail2b5kzm2H36DK+tnA/1Drjpd/ntPEpu8hSVS92QF06R9x
	 vOg6b4Qs7pZbykq3X5AkCT87XX2JmQpOmXMCzZKmS0UbRX5BRHrfR0jbvlT5iteM27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=qIWbYiTd0LtW/H3HlwpcmDlO8wygs+MNtLt3JwtvSsw=;
	b=S6zPB49XwEJ+PhS64F1AHcj78J/+uFEWjIrQJyPlgEf2A/lDac4Rl3WeagdiKVEN8T71
	 7ExB2h6UKKCCt7hjjDByl1i6ztyTMkFfw2NabGzkamso4PdyvilkKT6C91YBirhYYyUej
	 EnqA7wtoao1hPoghAIzqFE0/vaHQNd8EuqCXeXu17Tvh05Gq6Gl63jwc0yvTCD2xNekv0
	 6UG+oldeAt5z9r6xGae1OsQMifPpIMuqFShzZLkX41vKwOkkb7JtmPzoxs1MhzEDkRsXP
	 SujJo6fSJLqzQyg8AldSK0hOxHOeK+O18gp2uvW+P1+8XVgJvLGY0XB5/+nPXNc0Www==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jr6DsqSK;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12371606A320
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 17:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12371606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jr6DsqSK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797442854; x=1828978854;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=qIWbYiTd0LtW/H3HlwpcmDlO8wygs+MNtLt3JwtvSsw=;
  b=Jr6DsqSKFEF/pJX0CnfUlH5ufXMCWXMqOx0y8oXCFx1jTTrImpOVxS+I
   LYtt0S6ZYbHRo12L3Q5DHegN5dR/6kc2qT+TsyCxj+sLpDhPSBhdSJi9W
   D3cBXm4xkS6iENAsx0TQGg5Hyv9lcoL5ggL1p3SKxjt0mDCd0o9am9Pwj
   SEqlFXENFKbg0t2VdI0Ap/8XbRumF58541oF28n9Bq8tlyJ0sg2udjUG3
   UHmeK8kvguD8bRVpGAO3LlTs0Jx8fBCMACjeZd+8xlmguokt1hdroS+Yd
   7uHVdndIN7OcWpYxbklkJF4wTlPPMDN8On6R4BBE/pQBjJzXRQ6Vw46n/
   A==;
X-CSE-ConnectionGUID: lqpljg2bTbG+XqRaZLGpCg==
X-CSE-MsgGUID: JiqV7b75SkOIxJQIf3X53g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6551121"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6551121"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:53 -0800
X-CSE-ConnectionGUID: 4/U+DxYOScafU52o5qBJHQ==
X-CSE-MsgGUID: JDoMu3iZTgGy9XRQn62ybg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17517027"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO ahunter6-desk) ([10.245.244.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:40:46 -0800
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
Subject: [PATCH V2 05/14] perf/x86/intel/pt: Do not restore tracing after VMXOFF if it was stopped
Date: Wed, 16 Dec 2026 19:39:49 +0200
Message-ID: <20261216173958.102826-6-adrian.hunter@intel.com>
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

On CPUs that do not support Intel PT in VMX operation, VMXON turns
tracing off.  After VMXOFF, intel_pt_handle_vmx() turns it back on,
whenever an AUX transaction is open, by writing the event's control
value, event->hw.aux_config, to IA32_RTIT_CTL.  But that can turn
tracing on when it should stay off:

  - aux_config is not the only thing that decides whether tracing
    should be on.  Its trace enable bit can still be set while the
    event is paused, for example because it was opened with
    aux_start_paused, or stopped, for example by a throttle that raced
    with tracing being started.

  - An NMI can stop or pause the event after intel_pt_handle_vmx() has
    read aux_config but before it has written it.

So turn tracing back on only if aux_config has it enabled and the event
is neither stopped nor paused.  After turning it on, check again, and
turn it off if an NMI has stopped or paused the event in the meantime.
Tracing can then run only briefly, for a few instructions plus any NMI
that arrives in between.  As with the similar check in
pt_config_start(), that brief tracing can leave the cached output
position out of date, so invalidate it in the same way.

Also read pt->handle.event with READ_ONCE(), because an NMI can clear
it.

Fixes: 08c7454ceb94 ("perf/x86/intel/pt: Add support for pause / resume")
Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
Cc: stable@vger.kernel.org
---
 arch/x86/events/intel/pt.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
index 51b96af3b52a..a2386f62fabc 100644
--- a/arch/x86/events/intel/pt.c
+++ b/arch/x86/events/intel/pt.c
@@ -1590,6 +1590,13 @@ void intel_pt_interrupt(void)
 	}
 }
 
+static bool pt_event_should_trace(struct perf_event *event)
+{
+	return (READ_ONCE(event->hw.aux_config) & RTIT_CTL_TRACEEN) &&
+	       !(READ_ONCE(event->hw.state) & PERF_HES_STOPPED) &&
+	       !READ_ONCE(event->hw.aux_paused);
+}
+
 void intel_pt_handle_vmx(int on)
 {
 	struct pt *pt = this_cpu_ptr(&pt_ctx);
@@ -1613,14 +1620,22 @@ void intel_pt_handle_vmx(int on)
 	 * If an AUX transaction is in progress, it will contain
 	 * gap(s), so flag it PARTIAL to inform the user.
 	 */
-	event = pt->handle.event;
+	event = READ_ONCE(pt->handle.event);
 	if (event)
 		perf_aux_output_flag(&pt->handle,
 		                     PERF_AUX_FLAG_PARTIAL);
 
 	/* Turn PTs back on */
-	if (!on && event)
-		wrmsrq(MSR_IA32_RTIT_CTL, event->hw.aux_config);
+	if (!on && event && pt_event_should_trace(event)) {
+		u64 ctl = READ_ONCE(event->hw.aux_config);
+
+		wrmsrq(MSR_IA32_RTIT_CTL, ctl);
+		/* An NMI may have stopped or paused tracing before the wrmsr */
+		if (!pt_event_should_trace(event)) {
+			wrmsrq(MSR_IA32_RTIT_CTL, ctl & ~RTIT_CTL_TRACEEN);
+			pt_invalidate_output_msrs(pt);
+		}
+	}
 
 	local_irq_restore(flags);
 }
-- 
2.53.0

