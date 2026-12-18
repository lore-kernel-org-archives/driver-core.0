Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609903;
	b=MXcI6mqHnULJDf48/0mK8vrWNzKTj15bpR7JqKQbZM3cjdz6nO+CTNAROQfAcm6t7G+U
	 FW4CMQME7/rgfHZi3VhMvx3oSJwrfRhrA3M94OCTZRzI1moMlU4C7K4tq9IJD9G+omZZ0
	 46K/TMGX3/JuipIM4U1Id2iYz3OHCj9+C5QBC8vVBvkio85Gjki8rTjNFIF+ZRKttIAwy
	 7ZH9Os2lmS0PSmwY/ZESY0FhC3WN13nl/gfvYgoV471Fxl8wgIrqNrky4Tslms6lqHEo9
	 nP5rgypijYGDC0HP63bJvLJRJ0A/waCMGLdoFnmNAbohIYz8LGjJ06b8v874t14XP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609903;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=2Iwnx+ocXHgzb2B/miDfa5oWZMneQN0FzP4FzgL/i8s=;
	b=Xn2gx2SyfLPDQTp2+Rm8tLB5fD/7wepwGGXHSeQO3LFV7C7aNkIY5czYUIbTQueIRUFA
	 jVi5CvVnD7RTSBFOpERrr8bbvarLZ3gNLAkLkoeEaDvfI85NPc2m7MV0uYKEPxSzPj4Kc
	 V+2pCGB5K44PR5XdCCWMr7d2ZFPVIEx0nJNw2O/toLn6fPSRpSSXHGTsZWGXvRNwSFptU
	 UGeLJ1+yJNePuAQfSKCbJZbxj6N3bp+GH/WZcemb57o5PmcLf+lcsnpsceBNI2vh2u5P0
	 n3BSN5wYXTzdTchVFr4zEDPORYcNBz9E6lb+MeGAuNi6zs4coHrwt9goxCM/7UiImIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A3C606A33F
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 16:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A3C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeYjx-000000003nI-16sG;
	Fri, 18 Dec 2026 16:04:59 +0000
Date: Fri, 18 Dec 2026 16:04:56 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev
Subject: [PATCH] driver core: unbind a supplier only after its consumers
Message-ID: <4819eb9670354221a49c4d76f2ca989f97349024.1797607011.git.daniel@makrotopia.org>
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

__device_release_driver() drops the supplier's device lock while it
unbinds the supplier's consumers. A second unbind of the supplier that
takes the lock then finds the link of a consumer still being released
in "supplier unbind", which device_links_busy() does not count, and
removes the supplier's driver while the consumer's ->remove() runs.
The first unbind then sets the link, already "dormant", back to
"supplier unbind", and the next bind of the supplier hits the WARN_ON()
in device_links_driver_bound().

Count a "supplier unbind" link whose consumer is still bound as busy,
and have device_links_unbind_consumers() release that consumer, which
waits on its device lock for the concurrent release. Stop there once
the supplier is no longer unbinding, so the unbind that lost the race
leaves the links alone.

Fixes: 9ed9895370ae ("driver core: Functional dependencies tracking support")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
What is broken: a supplier's driver is removed while a consumer's
->remove() still runs, and the device link is left in "supplier
unbind" with the supplier unbound.

Seen with synthetic platform devices only, in an x86_64 VM and on an
arm64 board, no report from the field is known:
 - supplier S, consumer C with a managed link, C's ->remove() sleeping
   1.5 s by a test knob
 - two concurrent writes of S to the driver's unbind attribute, then a
   bind of S
 - S's ->remove() returned before C's, and the bind hit the WARN_ON()
 - randomised runs of requests, unbinds, binds and device removal with
   such a link hit it 0 or 1 times in 300 iterations, with
   device_schedule_reprobe() [1] as one of the unbinders

Testing in an x86_64 VM, next-20261217 with device_schedule_reprobe()
v6 [1] and its test-only instrumentation for the synthetic devices,
KASAN, PROVE_LOCKING, DEBUG_OBJECTS and kmemleak:
 - reproducer above, without the fix: S removed before C, link left
   in "supplier unbind", WARN_ON() at the bind
 - with the fix: C removed before S, link "dormant", bind clean
 - 300 random interleavings with the link: one WARN_ON() without the
   fix, none with it
 - with the fix, the device_schedule_reprobe() test suites: no splat,
   no kmemleak report

[1] https://lore.kernel.org/all/cover.1796941620.git.daniel@makrotopia.org/

Tool use: found by an LLM coding assistant while stress-testing
device_schedule_reprobe() with synthetic devices; it reduced the
reproducer, traced the cause and drafted this fix, which I reviewed.

 drivers/base/core.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 9ac1f18c6b2eb..966f26d0f033e 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1593,13 +1593,23 @@ void device_links_driver_cleanup(struct device *dev)
 	device_links_write_unlock();
 }
 
+static bool device_link_consumer_releasing(struct device_link *link)
+{
+	enum dl_dev_state status = link->consumer->links.status;
+
+	return link->status == DL_STATE_SUPPLIER_UNBIND &&
+	       !device_link_test(link, DL_FLAG_SYNC_STATE_ONLY) &&
+	       (status == DL_DEV_DRIVER_BOUND || status == DL_DEV_UNBINDING);
+}
+
 /**
  * device_links_busy - Check if there are any busy links to consumers.
  * @dev: Device to check.
  *
  * Check each consumer of the device and return 'true' if its link's status
  * is one of "consumer probe" or "active" (meaning that the given consumer is
- * probing right now or its driver is present).  Otherwise, change the link
+ * probing right now or its driver is present), or if a concurrent unbind of
+ * the device is still releasing the consumer.  Otherwise, change the link
  * state to "supplier unbind" to prevent the consumer from being probed
  * successfully going forward.
  *
@@ -1619,7 +1629,8 @@ bool device_links_busy(struct device *dev)
 			continue;
 
 		if (link->status == DL_STATE_CONSUMER_PROBE
-		    || link->status == DL_STATE_ACTIVE) {
+		    || link->status == DL_STATE_ACTIVE
+		    || device_link_consumer_releasing(link)) {
 			ret = true;
 			break;
 		}
@@ -1643,7 +1654,9 @@ bool device_links_busy(struct device *dev)
  * If that's not the case, change the status of the link to "supplier unbind"
  * and check if the link was in the "active" state.  If so, force the consumer
  * driver to unbind and start over (the consumer will not re-probe as we have
- * changed the state of the link already).
+ * changed the state of the link already).  A consumer that a concurrent unbind
+ * of @dev is releasing is waited for the same way.  Stop once @dev is no longer
+ * unbinding, as a concurrent unbind has completed or @dev has been bound again.
  *
  * Links without the DL_FLAG_MANAGED flag set are ignored.
  */
@@ -1654,6 +1667,11 @@ void device_links_unbind_consumers(struct device *dev)
  start:
 	device_links_write_lock();
 
+	if (dev->links.status != DL_DEV_UNBINDING) {
+		device_links_write_unlock();
+		return;
+	}
+
 	list_for_each_entry(link, &dev->links.consumers, s_node) {
 		enum device_link_state status;
 
@@ -1669,7 +1687,8 @@ void device_links_unbind_consumers(struct device *dev)
 			goto start;
 		}
 		WRITE_ONCE(link->status, DL_STATE_SUPPLIER_UNBIND);
-		if (status == DL_STATE_ACTIVE) {
+		if (status == DL_STATE_ACTIVE ||
+		    device_link_consumer_releasing(link)) {
 			struct device *consumer = link->consumer;
 
 			get_device(consumer);

base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.56.1
