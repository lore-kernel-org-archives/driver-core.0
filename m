Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079642;
	b=pzLPA6f4oEJxEcpGdy90//ZRw96NGDwpK67QaoN1nWjBdw7M2fj7JUNojjFdyjCIcD/4
	 AFSwyaQEtfL0arFjVWFmWhDUPIgZRSFHQzoDC3U9QOz8HEsQHTxJtNSKbMxAAS+L4RuqJ
	 YchRoLE2R1UQBotpOLEKpNXJyTm4+vz9QnAq8DCrfw850qW/OW6xyp3r+2QBSAg5NcRTJ
	 eJFjTxKSh2t/a8jdfLuMOi8dslAC7zc94/f1ldFoBygNyynujPCMab2OOr1Niqzzw5TVP
	 V0o50jmv+MAYQYctFH05S98cEiUl9JvKfa+vXY3qhT9IYs4rmq9NwN2pN2dcyQYBMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079642;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=cEVLLyEyxBLvh+tlvPYcjZzbVgMTTSXIur+o2G05A+0=;
	b=lMD5QxC3ULLueIvwWfQ90Wbl2U5LHMLuXwBHvrqAISNY1QbhXrJxRSeeetXefr6yDDyX
	 ERzWqUSgZHcMID70KPYhdXtyHzM8kMBqkIOOo+D3IKqprmjfJk05joq8W7zksitL0sCSu
	 MIjA7W+xF6yFQIyMFTtmAaCTgsZIf2/oJ+g3M94Jy9LLYBzNPGWQy8k2AO1o5DkwsB4eB
	 Gdut8M5rmXw5AqR+fThVIdXDcDJIQjdv7BvZDpSKUkOF+kPoPMMIJW6VhuokjdtIH/70g
	 w1bZpWzcj17d3n6DpimbBnk57BJKeXgmPUIoklyiW2sbV6FLnQV/v7gKYK8CK62m2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qPJimXdh;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 752F5606A33C
	for <driver-core@lists.linux.dev>; Sat, 12 Dec 2026 12:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752F5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qPJimXdh
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 916FB20B7168; Sat, 12 Dec 2026 04:47:16 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 916FB20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079636;
	bh=cEVLLyEyxBLvh+tlvPYcjZzbVgMTTSXIur+o2G05A+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qPJimXdhoH8g5xvT/d54dYQjSu/NZnBdGJqDTcbPjNrfZh1G2qyX4iB0W+Fqds/v7
	 +kSJRgTShjXPp6wDFAtnWIPBUxhpZ2znz07k5ULjwwGbGkxk4PdQ6PFqkrqocrXWWd
	 fLeGXgFSvi5SGrqjy93+et/s0pCPErbrZmKfh05M=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Tony Luck <tony.luck@intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-edac@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	ssengar@microsoft.com,
	srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com,
	dwmw2@infradead.org,
	epetron@amazon.de,
	will@kernel.org,
	tatashin@kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [RFC PATCH 2/7] x86/PCI: Enable IO ECS on all CPUs in parallel
Date: Sat, 12 Dec 2026 04:46:10 -0800
Message-ID: <20261212124607.1623011-11-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1564; h=from:subject; bh=jaVy18dXxh5Pi7n8ok+j/jyRiVDnlZHEWdDpoVUbBic=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlncTudL6bsU+93p/11hMfk4AzR1W0Of/9UIh/u77w3Zfd NZtOdZSyMIhxMMiKKbL0rcw601H7vzjo1CxPmDmsTCBDGLg4BWAiBxcx/HcO6Pcpy+2aefnoZs1Uxr Lrx096B+3+fXhDk0xK9TY9KTtGhgOXVBJVyxYLl171zAhJWbNCeH5J5Jz4NWXZHNdb0lKzGAA=
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

pci_io_ecs_init() sets up a hotplug state whose startup callback enables
access to the extended config space through IO ports on the CPU it runs
on. While setting up the state, the callback runs in the hotplug thread
of each CPU in turn. The callback itself only reads and maybe writes an
MSR, so most of the time goes into waking up the hotplug threads and
waiting for them, one CPU after the other. In a VM with 640 vCPUs this
takes about 40 ms.

The MSR is NB_CFG, which can be shared by the cores of a node. But the
callback only ever sets the same bit in it, and nothing else in the
kernel writes NB_CFG while the callbacks run, so the callback can safely
run on several CPUs at the same time. Use cpuhp_setup_state_parallel()
to run it on all CPUs at once. In the same VM, the time drops to less
than 10 ms.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 arch/x86/pci/amd_bus.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/pci/amd_bus.c b/arch/x86/pci/amd_bus.c
index 342371081f60..6ebc334e2c2a 100644
--- a/arch/x86/pci/amd_bus.c
+++ b/arch/x86/pci/amd_bus.c
@@ -388,8 +388,9 @@ static int __init pci_io_ecs_init(void)
 	if (early_pci_allowed())
 		pci_enable_pci_io_ecs();
 
-	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "pci/amd_bus:online",
-				amd_bus_cpu_online, NULL);
+	ret = cpuhp_setup_state_parallel(CPUHP_AP_ONLINE_DYN,
+					 "pci/amd_bus:online",
+					 amd_bus_cpu_online, NULL, 0);
 	WARN_ON(ret < 0);
 
 	pci_probe |= PCI_HAS_IO_ECS;
-- 
2.43.0

