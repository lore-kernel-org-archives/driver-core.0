Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046860;
	b=Fr+J5Jp5BjlohrXBJPt8goCdTspnK80w20hvIJhxcwnqkOQ2q+I9yZ4BIxckGk4cZWef
	 Stlk4RYnUzogP3LgqWSn/zpg/H0GCG0i5u+E5SbOIdqCc7VniZ7XYwRvYrXzdVmXxKNxY
	 n/D+UoLt9yVvG0T0MPAnjQmejmHwmqDocLamCt5uVudhyKmbG3uRuRp82e+kl9SnyWl3L
	 110Ne+CG/D53Y4mOcUXLiIDPHqjgtQq0VyRV4IXeL5zasDApcT7xDXclz5teMGBjbtPzT
	 OhV5F62wvO7vGVQ5IlOWlUf9IEjpEpnXG7nXBs1IS3E3sGXiYahmAYwuZdaDbgx3vFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046860;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CBI7qHrAbpzu82MFJ6+jHjxPtMPf7LEPT8Q7n2rgOmY=;
	b=zFjiT9h+OcupHyPdrmHWWnFgjGsGrcfVvc5gzHmCPDm+r6Pzu1W4zUsTIWD56OjXxOVo
	 8MH0RiXi0yhmCgA6OAL4ks+kRHpRtmJd8dTwGmeUYdu6yg0oGok27Q2ji9YgtDwCiKfnZ
	 EdIziR67a0RMxjzU1WiSl+Er/gLgnDgVsqPbvm3+R5AJlNJlsXZyia/cV/hsTFPm2a1F0
	 a2THN31bJBDVi13tAkAvrinmfomsACVJVemHKRFZgJ3qRrkqnepYwX1abbQ4R3npMTfqv
	 U/5D5afoLHXrKEsqDAq8BGVLT/Oq4aMZmRtZQ5Iky0iVxr3XawMlKj8ZP1BMwe8mFyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=iOfAuyAa;
	arc=none smtp.remote-ip=203.205.221.240
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com [203.205.221.240])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0C7606A31A
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 17:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=iOfAuyAa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798046854;
	bh=CBI7qHrAbpzu82MFJ6+jHjxPtMPf7LEPT8Q7n2rgOmY=;
	h=From:To:Cc:Subject:Date;
	b=iOfAuyAanRI2rlFRNjw7ug14h/YH4nStVIOPEMefemhN3c92jl1Z5DHozbAPfLb2m
	 kM1pqoCWgS/XzIkJxtxnvaO6spRxoUotNvzhT4wNVSk0O/Kjzcl5bc090GbQg272jq
	 Vo4r9EJA6fy+Yhqw8VtBD8EhPznJL/ze9WCeSbVw=
Received: from localhost ([122.4.67.128])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 6DD2C608; Thu, 24 Dec 2026 01:27:29 +0800
X-QQ-mid: xmsmtpt1798046849tk8zgac2h
Message-ID: <tencent_07CCECE85A180B76B493621ECC0534CB5505@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GeQclGkH9eitZaQ9sZA7HBDm+YnfTj6rMGlLiLsJtB6e+lWDOs1
	 ncQ+X1CGiHD+GRzUsECmITJ0XLcNBubP1rR6iSTNzOkTqXwQ9WWZkbr8cJRhq+7vgu8xak4uisSO
	 TuqXneoAec0QFZ0QPi1AF3EbGorPdAVSq0eGDTfIsbUaG6bVr32M6jCuoXN5KRa6YWhiKQWtrNsz
	 DlZpSX7NiXkCsZ2i1RACglZHIb/3v7wY9kQ8hIFceVD05FfchFdDW0YdxKlxYmciTG4ujW117kEI
	 KmyYfZ5SmRedbtEQBUfBQMWQuXusc19ztORuyyrKpfv5ZokWcca2ij+Q2aFqH+rypav15w0Hj5ej
	 lsHxlVtxUDj6YV3tfwdhyul1r0YhTzbqqvu+FeXHsbmc5MTHigAdFrdROHgOj3FYpg2Zy4Gze78I
	 493VPVfyDNAheeOmGm+Eh9tNfDstKmQWCqz1aZ0g2lJq7FhxmN+nhYesvsM01utSeFcJJvp0qEoX
	 Y26d27RC3OVwEmpptJmzGre2b6W9+OZ6FfJ+7PKkp9CE06Qu4y/4L3rXEypU5dMbM2t5UwFWVHW8
	 v3aZ57Kjyq0AEv1EJHPT13kGUKahuA0lbFjYNyNz2XXXMLZJ2XJrrhY0Uaau7nOntDUSs28baKlk
	 0bt4Y8kNG81riGujqAwTBSqGZwA7YNdAOa4juSC7nwog4cbCo3TK2STww7BFr6bKDGWU3L0IJqka
	 yk0rRs1Q8s+9iGn4UzKgREgJWKPyhohhmTl5MtxWJh7C+uOmrEo30Id1IWqp8R2JedobIDsFgyTU
	 +MuTU0UlfZcqtwFz/yv3aOhJJodXIsvX33C2OZ4s3QKgox5OiKvUnnHiPe8vt+/V4l2VRKXheBwp
	 ROkXKSPyXSg3FgSGf9TStrOotjM3gaKdPB3znweUfv+kC/iROohqBpkPRP+yPsGPIaHcv68bgq9M
	 SUa8ymGjQloF9l4eBibxb2Lx5BRniabz6QbPxlj4jnCV4SG/e3VCxn1INbLtzgKSGAet6zWEVxr6
	 l7PapRrDJWnbuIcldK2Nj/f8WokpmRxjUAfQiN8xJScv3GHVMFAOZLlb9zeUM6fPp9xbgG9hvoMH
	 2Vqyf1
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Ruiqi Liu <Pnut@vip.qq.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] driver core: distinguish skipped SYNC_STATE_ONLY device links
Date: Thu, 24 Dec 2026 01:27:26 +0800
X-OQ-MSGID: <20261223172728.38575-1-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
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

This 2-patch series fixes a runtime PM reference-count ordering bug in
device_link_add() and stops fw_devlink_create_devlink() from logging
spurious KERN_ERR failures when a proxy DL_FLAG_SYNC_STATE_ONLY device
link is intentionally skipped because the consumer has already probed.

Problem
=======

When an early-bound parent device (such as rockchip-pm-domain bound at
postcore_initcall) owns non-device child firmware nodes that reference
later suppliers, fw_devlink attempts proxy links with flags 0x180
(DL_FLAG_INFERRED | DL_FLAG_SYNC_STATE_ONLY).  Inside device_link_add(),
SYNC_STATE_ONLY links are intentionally skipped once
consumer->links.status is neither DL_DEV_NO_DRIVER nor DL_DEV_PROBING.

Because device_link_add() returns NULL for both this intentional skip
and genuine failures (invalid flags, runtime PM activation failure,
!device_pm_initialized(supplier), reverse dependencies, -ENOMEM, or
device_register() errors), fw_devlink_create_devlink() treats the skip
as an error, emits "Failed to create device link (0x180)" at KERN_ERR,
and returns -EINVAL.

While auditing device_link_add() to separate error returns from the
intentional skip, we also found that pm_runtime_get_sync(supplier) is
called before validating DL_FLAG_SYNC_STATE_ONLY flag combinations,
which leaks a supplier runtime PM usage count on invalid flag
combinations such as DL_FLAG_SYNC_STATE_ONLY | DL_FLAG_PM_RUNTIME |
DL_FLAG_RPM_ACTIVE.

Series Overview
===============

Patch 1 moves pm_runtime_get_sync(supplier) after the
device_link_flag_is_sync_state_only() check so all flag validation
completes before taking a runtime PM reference.

Patch 2 factors device_link_add() into an internal __device_link_add()
helper returning a valid link on success, NULL strictly for the
already-locked intentional SYNC_STATE_ONLY skip, and ERR_PTR(-errno)
on real failures.  The exported device_link_add() keeps its existing
API and semantics (converting ERR_PTR to NULL), while
fw_devlink_create_devlink() preserves dev_err() + -EINVAL for real
errors and logs dev_dbg() ("Skipped device link") + returns 0 for the
intentional skip.  Child fwnode_link edges are intentionally left
intact so async buses (such as SDIO/USB) that register child devices
after parent bind do not lose real dependencies.

Verification Summary
====================

1. Physical Hardware (Cool Pi CM5 GenBook, RK3588, 6-boot controlled
   HIL on Linux 7.3.10-edge with Rockchip patchset + Rocket NPU and
   lid DT overlays; zero test-fixture code deployed):
   - Boot 1 (7.3.10-edge-dl-base, unpatched): 3 Failed (0x180) errors
     (2x power-domain@8 -> 2-0042, 1x power-domain@12 -> spi2.0).
   - Boot 2 (7.3.10-edge-dl-pm01, Patch 1 only): unchanged 3 Failed
     (0x180) errors (2x @8, 1x @12).
   - Boot 3 (7.3.10-edge-dl-full, Patches 1+2, booted with
     log_buf_len=4M core.dyndbg=+p): 0 Failed errors and exact 3-for-3
     Skipped device link (0x180) dev_dbg hits:
       [1.520174] rockchip-pm-domain ...: Skipped device link (0x180)
         with supplier 2-0042 for .../power-domain@8
       [1.620178] rockchip-pm-domain ...: Skipped device link (0x180)
         with supplier spi2.0 for .../power-domain@12
       [1.631861] rockchip-pm-domain ...: Skipped device link (0x180)
         with supplier 2-0042 for .../power-domain@8
   - Boots 4-5 (7.3.10-edge-dl-full, clean warm reboots without
     dyndbg): 0 Failed errors, 0 Skipped lines, all 3 Rocket NPU cores
     (1179210309) + /dev/accel/accel0 + vdd_npu_s0 (700 mV, users=2)
     operational, devices_deferred empty, 0 Oops/BUG/panic.
   - Boot 6 (restore stock 7.3.10-edge-rockchip64 without Rocket
     overlay): stock 1x power-domain@12 (spi2.0) Failed (0x180) error
     reappears, confirming reversible causality.

2. Offline ARM64 QEMU KUnit (40 independent QEMU boots / 41 archived
   console logs, GCC 14.2.0, QEMU 10.0.13, -smp 2, PROVE_LOCKING,
   DEBUG_LIST, SLUB_DEBUG, SLUB_DEBUG_ON, DEBUG_TEST_DRIVER_REMOVE=n;
   using a local-only KUnit fixture NOT included in this series):
   - 24-run main matrix ({base, fixture, patch1, patch1+2} x
     PM_SLEEP={y,n} x fw_devlink={on, default(rpm), permissive}): all
     4 proxy phases drop from 1,1,1,1 Failed (0x180) to 0,0,0,0 under
     patch1+2 while genuine errors (no_pm 0x180 under PM_SLEEP=y,
     unregistered supplier, reverse dependency 0x120/0x124, strict
     NULL public API contract) remain intact.  Existing upstream #6
     retains its baseline permissive failure; #9 skips when
     PM_SLEEP=n.  0 Oops/WARN/BUG/lockdep/SLUB/cleanup errors.
   - 3 dyndbg runs (on/rpm/permissive): exact 1 Skipped (0x180) per
     proxy phase; genuine no_pm (#9) remains Failed (0x180).
   - 3 standalone runtime PM refcount probe runs (default rpm):
     invalid SYNC_STATE_ONLY|PM_RUNTIME|RPM_ACTIVE leaks 1->2 on base
     and stays balanced 1->1 on patch1 and patch1+2.
   - 2 full drivers/base/test 6-suite built-in runs: 24/0/0 (patches
     only, no local fixture) and 30/0/0 (with local fixture).
   - Module build + live QEMU initramfs init_module load
     (DRIVER_SWNODE_KUNIT_TEST=m): 0 modpost issues, byte-identical
     Module.symvers vs base (no exported-symbol changes), 12/0/0.
   - 5 mode-mismatch negative checks, 1 controlled mid-test abort and
     driver re-registration check, 2 fail-first fixture checks, and
     tools/docs/kernel-doc -none -Werror on base, patch1, patch1+2.

Known Scope Boundaries
======================

- Offline KUnit used SLUB_DEBUG/SLUB_DEBUG_ON rather than KASAN.
- Linux 6.18.70 HIL with these patches and active Rocket NPU inference
  workloads remain separate and are not claimed here.
- No local KUnit fixture is included in this submission.

Tool-Assisted Development Disclosure
====================================

Per Documentation/process/generated-content.rst and
Documentation/process/coding-assistants.rst, this series was developed,
cross-reviewed, and verified with a heterogeneous dual-model AI
workflow plus automated hardware-in-the-loop testing on physical
Cool Pi CM5 GenBook RK3588 hardware:
- Antigravity CLI (Gemini Neon): root-cause analysis, patch authoring,
  40-boot offline ARM64 QEMU KUnit verification, 6-boot 7.3.10-edge
  HIL execution, and mail series preparation.
- OpenAI Codex (gpt-6.3-astra): independent adversarial plan reviews,
  independent offline KUnit audit and container re-runs, and
  independent 7.3.10-edge HIL evidence and restore-state audit.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 drivers/base/core.c | 194 ++++++++++++++++++++++++++++++----------------------
 1 file changed, 114 insertions(+), 80 deletions(-)

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.47.0

