Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942381;
	b=SB/9E6pC6qu3F0QB8TqiImug1l8BDjvOTexdwZyuId8TBeM/H5eARHzubdFKXkoOyqb4
	 EHIiPmCTSHKMKg8RU0CCnNpCjCqFD6RYJH+VdGbKjfTF/mJR6KFrFoe+JrO+daJXjtRul
	 +AnITMedeU9l9UXplcRO+iq3rCHRlfrhkPMVSQa6bty9s/34z56GDgOtQx4+nF5AZXJHb
	 Z+I/TdEqz6yx71gh0ztqke1wQrAqgxjYQA2rtT6H5ivu/k3Z3OJoqssLfJ+RxJv5TSxyN
	 DZ6JDsr3tEBsjbiHCA5d7JSYy65xH7/3X6/cqrwBXcknMhVMpsHPFZEYdRQaBgSlnHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942381;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=XEglGIjq1c/Zpjkj6oNUf5dtAjbYgP0PERNqt08O9YI=;
	b=u2fJSE6jkLRNHdcBYAI45j89D38pJg45TTtjX11QD9HEEPmsOwcLH1XdmdkSywO9y8oS
	 9DsO0QjaXMtacYHvrY0EHYhmbQvshNrpRsSoJ0CWk4Rcn3lf9YbMuBaoFrg0XsNLtaSsw
	 /r26IHsdfK9T0fDfitNljgD7/dp4JGxh8DmasbmyVmumlY8oZfiGtLRR7BVC04sHcVcch
	 bAmTz4+Tw8CveWwUx1ExDxwVqDzow3GRy1tPzbJUsopOAwiTUHMvqcivdMCCoK0rhS0q7
	 WUSTALzb0GGNwIhvKJez0LI9+ql35aYoal7llm95l5LZv9ddmwQ7Xkx+L+8pRo7LCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06068606A338
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 22:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06068606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xblCb-000000007vv-00JO;
	Thu, 10 Dec 2026 22:39:37 +0000
Date: Thu, 10 Dec 2026 22:39:34 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Nikolay Bryskin <nbryskin@gmail.com>, driver-core@lists.linux.dev,
	linux-bluetooth@vger.kernel.org, linux-wireless@vger.kernel.org
Subject: [PATCH v5 0/4] device_schedule_reprobe(): core helper and conversions
Message-ID: <cover.1796941620.git.daniel@makrotopia.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

iwlwifi and hci_h5 re-probe their own device from a work item in module
text ending in module_put(THIS_MODULE), which a concurrent rmmod can
race, and nothing ties the re-probe to the binding that asked for it.
btintel_pcie re-probes synchronously from its own reset work. This
series adds device_schedule_reprobe() to the driver core and converts
all three.

Patch 1 is for driver-core, patch 2 for iwlwifi-next, patches 3 and 4
for bluetooth-next; the series is based on linux-next, which carries
all three. Patches 2 to 4 need patch 1 in their tree. Patch 1 has had
no review from the driver core side since the RFC, and a review or an
ack of it is what the series is waiting for.

Tested on an Intel AX101, incl. PROVE_LOCKING and DEBUG_OBJECTS_WORK:
a re-probe, and an unbind, rmmod, PCI removal, suspend and reboot with
one pending. The unbind and the removals cancelled it, and it ran after
resume. The stock iwlwifi code undid the unbind, and rmmod with its
work held just past module_put() oopsed in lockdep.

Patch 3 has been tested by Hans de Goede in an earlier version of the
series, patch 4 is still untested for lack of hardware.

Changes since v4 [8]:
 - rebased onto linux-next
 - patch 1: need_parent_lock is a device type flag since commit
   0f554506a3fc ("driver core: fix parent lock use-after-free on USB
   disconnect"), which v4 does not build against; the refusal of such
   devices tests the device type
 - patch 1: Tested-by from Nikolay Bryskin, who ran it under an
   hci_qca conversion that waits for the helper [9]
 - patch 1: Assisted-by dropped, following commit 1e035297ffda ("docs:
   remove Assisted-by references"); tool use is described below
 - the mxl862xx flash series [6] still waits for this helper, while
   its fwupd side has been merged and released [10]

Changes since v3 [4]:
 - patch 1 was reworked as patch 3/6 of the mxl862xx devlink flash
   series, v13 to v19 [5][6], which netdev has deferred until this
   lands; its history summarises the changes
 - patch 1: Hans de Goede's tags dropped [7]; patch 3 keeps his, its
   code being unchanged, but a re-test would be welcome
 - patches 2 and 3: Fixes: tags
 - patches 2 to 4: commit messages updated; rebased onto bluetooth-next

Changes since v2 [3]:
 - patch 1: use dev_err_probe() for the re-probe error path so a
   re-probe deferred at resume no longer logs a spurious error; pick up
   Hans de Goede's Tested-by/Reviewed-by
 - patch 3: pick up Hans de Goede's Tested-by/Reviewed-by
 - patch 4: rebased onto bluetooth-next, whose btintel_pcie has four
   dump workers rather than the single one the v2 mainline snapshot had
 - base the series on bluetooth-next instead of v7.2-rc7 so the
   bluetooth patches apply for their maintainers

Changes since the RFC (v1) [1]:
 - pin the parent device across the deferred work and re-lock it across
   device_attach() on need_parent_lock buses (found reviewing the
   mxl862xx posting [2])
 - schedule the work on system_dfl_wq instead of the deprecated
   system_unbound_wq
 - thread the series properly (the RFC's patches were unthreaded)
 - drop RFC status

[1] https://lore.kernel.org/all/anpxFdwNxk0XwPjQ@makrotopia.org/
[2] https://lore.kernel.org/all/cover.1786922210.git.daniel@makrotopia.org/
[3] https://lore.kernel.org/all/cover.1787185594.git.daniel@makrotopia.org/
[4] https://lore.kernel.org/all/cover.1787281239.git.daniel@makrotopia.org/
[5] https://lore.kernel.org/all/cover.1788783126.git.daniel@makrotopia.org/
[6] https://lore.kernel.org/all/cover.1791035885.git.daniel@makrotopia.org/
[7] https://lore.kernel.org/all/aqlPPyblTK8c6-zZ@makrotopia.org/
[8] https://lore.kernel.org/all/cover.1792203271.git.daniel@makrotopia.org/
[9] https://lore.kernel.org/all/20261025212948.11474-1-nbryskin@gmail.com/
[10] https://github.com/fwupd/fwupd/commit/e50c9e5ab39d31242e664efbbf441fd46d15a0cd
---
Tool use: device_schedule_reprobe() was designed and first implemented
by hand. Its later revisions answer AI review (Sashiko on the mxl862xx
postings, and local runs of the same prompts). An LLM coding assistant,
given those findings and the threads of the earlier postings, helped
reproduce them and drafted the resulting changes to patch 1, the commit
messages since v4 and the changelogs; for v5 it rebased the series and
adapted patch 1 to the need_parent_lock move. Every decision and the
final review are mine, and the runtime tests above were run by hand.

Daniel Golle (4):
  driver core: add device_schedule_reprobe()
  wifi: iwlwifi: use device_schedule_reprobe()
  Bluetooth: hci_h5: use device_schedule_reprobe()
  Bluetooth: btintel_pcie: use device_schedule_reprobe() after reset

 drivers/base/base.h                           |   4 +
 drivers/base/dd.c                             | 168 ++++++++++++++++++
 drivers/bluetooth/btintel_pcie.c              |  47 +++--
 drivers/bluetooth/hci_h5.c                    |  43 +----
 .../net/wireless/intel/iwlwifi/iwl-trans.c    |  40 +----
 include/linux/device.h                        |   2 +
 6 files changed, 205 insertions(+), 99 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1
