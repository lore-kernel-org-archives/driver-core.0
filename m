Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614613;
	b=oUQsWjicFg2JRgLXbrwveXWmF4VRDsWbaEJMPQ7F9SDZ8K1dqHGSj+e/YbjVp2rNt6VT
	 r5Aj9evVV1YujKdCo/UNvv4JfaJEP0AD0SGW9f0i8Piuf/0MEujO2x4wGUbfF2VSxjfla
	 tdFGvd36VbeSvkg/BzXa6uKvQf0pTbq53S3arvF9ovgm+9tlX+bpdQlfGvB4g1APXO5nb
	 pyYgE0a3WdY6F62/jGEvg9tMubuxCQjIrzfUAszR5ckBLR/wLT20S81Vxo23tiYpDsVAW
	 KNdfCsJ3BfDRTi6Qs7t0kNSFw9Dk5Js9+ehfTo9l+gTc0Eq2tupulRPaRVzKFkHNdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y1FoFkRv5eiZAwuIdfdsD1VWTY4yj81kkzp37Ti1wWw=;
	b=e5OnZPSAcTUjJSXv3uTh+CJhm2o/LZWWotN7IPu2b3nk1IqaemRQ0mL0Le0yQgLmvz9D
	 PNDOOce8ozNGDILOXF30IwYF9vGV6e0HmJQH+q9WYY8CZuNTVv2q2N+hE/bhuzRNEj66d
	 FUEisJc5VeFgTb/+TP2EjLRv+7MESinDoMEndJX+GcGxRgffz0QXQA3mHi1uACEYTrisw
	 /xxXzK+/k8JTrTv8MRvzV2BDGF9gAoOPeuRDhq8G/1wIUQUt44SnKAvqXx6ytK4RwLISh
	 mIskyv3ylxHoRADeCLewqClNP58+D7WGs+JDAiYmiKz0mNPAJcOPDwEGgQUTC4+WEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEXB3FEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73B3606A31D;
	Mon,  7 Dec 2026 03:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEXB3FEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D2A1F00A12;
	Mon,  7 Dec 2026 03:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614613;
	bh=y1FoFkRv5eiZAwuIdfdsD1VWTY4yj81kkzp37Ti1wWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HEXB3FEwB25zSo/F6+k0C4DS6ElxJHKmxAXAG0zjZPqLc92gFHNbomYKo6XIF5Vla
	 N7tIi8pNAQ3ftC9OsHvRaheMtyiaRpN6Jt1HNfxuTtn6dYU7CE8c+K8JugG0i5pN66
	 X8JT5MWxlUnLgJ/oiCbGjHUEuQMKhTHZWioVIqxlK59sJOlyiC/Ob5WmvKXo7G7qA5
	 1zXeVZCUKvmRy0OHPlsEMULjMTxBmmTkYxM9Jul+ibUMTXLPE8HcxnnU4DYuSJ1jd2
	 asC9w+BNaolttvL9it2Fk/ZBXIRg8dBd0aDystSUWReGAYY+ix1f5FgnUM6BFy8wVd
	 X25ZExe2gu7bA==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	tzungbi@kernel.org
Subject: [PATCH v17 4/4] reset: Leverage revocable for accessing struct reset_controller_dev
Date: Mon,  7 Dec 2026 11:36:12 +0800
Message-ID: <20261207033612.161242-5-tzungbi@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207033612.161242-1-tzungbi@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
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

Commit 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
protected the `rcdev` pointer in `struct reset_control` with SRCU so
that the reset core can handle suppliers unbinding while consumers still
hold reset control handles.

Because `struct reset_control` handles can outlive `rcdev`, each of the
N handles had to embed its own `srcu_struct` and call synchronize_srcu()
on release, and reset_controller_unregister() had to call
synchronize_srcu() N times in a loop.

Leverage dynamic revocable to allocate a single reference-counted
`struct revocable` for `rcdev` shared across all N `struct reset_control`
handles (1-to-N).  This reduces N `srcu_struct` instances per controller
to 1, drops synchronize_srcu() from reset_control_put_internal(), and
replaces the N synchronize_srcu() calls on unregistration with a single
revocable_revoke().

Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
---
Test:
$ ./tools/testing/kunit/kunit.py run \
        --kconfig_add CONFIG_RESET_CONTROLLER=y \
        --kconfig_add CONFIG_RESET_KUNIT_TEST=y \
        reset_test

$ ./tools/testing/kunit/kunit.py run \
        --kconfig_add CONFIG_RESET_CONTROLLER=y \
        --kconfig_add CONFIG_RESET_KUNIT_TEST=y \
        --kconfig_add CONFIG_PROVE_LOCKING=y \
        --kconfig_add CONFIG_DEBUG_KERNEL=y \
        --kconfig_add CONFIG_KASAN=y \
        --arch=x86_64 \
        --raw_output=all \
        reset_test
---
v17:
- Address Sashiko review:
  - https://lore.kernel.org/all/sashiko-outbox-243364@kernel.org
  - Keep rstc entries on rcdev->reset_control_head until after
    revocable_revoke() completes in reset_controller_unregister() so
    concurrent reset_control_acquire() calls still see acquired exclusive
    handles and return -EBUSY.

v16: https://lore.kernel.org/all/20261201130303.14530-5-tzungbi@kernel.org
- Rebase onto next-20261130.
  - Fix conflicts mainly with bd357ffa1145 ("reset: core: Serialize concurrent
    deassert/reset of shared resets").
- Drop __reset_control_free() as it was a 1-line function.
- Reorder in reset_controller_unregister().
  - Move rstc to the local list (with kref_get()) before revocable_revoke().
  - reset_controller_remove() can only be called once (either in
    reset_controller_unregister() or reset_control_put_internal()).
  - Drop the list_empty() guard in reset_controller_remove().

v15: https://lore.kernel.org/all/20261102161710.24076-5-tzungbi@kernel.org
- Rename:
  - "rev" -> "revocable" in struct reset_controller_dev.
  - "rev" -> "rcdev_revocable" in struct reset_control.

v14: https://lore.kernel.org/all/20261011121246.162759-6-tzungbi@kernel.org
- New to the series.
---
 drivers/reset/core.c             | 126 ++++++++++---------------------
 include/linux/reset-controller.h |   3 +
 2 files changed, 41 insertions(+), 88 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 0bff49d9b558..4869ba740a2b 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -24,8 +24,8 @@
 #include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/reset-controller.h>
+#include <linux/revocable.h>
 #include <linux/slab.h>
-#include <linux/srcu.h>
 
 static DEFINE_MUTEX(reset_list_mutex);
 static LIST_HEAD(reset_controller_list);
@@ -37,9 +37,7 @@ static DEFINE_IDA(reset_gpio_ida);
 
 /**
  * struct reset_control - a reset control
- * @rcdev: a pointer to the reset controller device
- *         this reset control belongs to
- * @srcu: protects the rcdev pointer from removal during consumer access
+ * @rcdev_revocable: revocable handle for accessing the reset controller device
  * @list: list entry for the rcdev's reset controller list
  * @id: ID of the reset controller in the reset
  *      controller device
@@ -53,11 +51,10 @@ static DEFINE_IDA(reset_gpio_ida);
  *                   will be either 0 or 1.
  * @shared_lock: serializes the shared refcount update and the hardware op for
  *               controllers whose ops may sleep (rcdev->can_sleep); taken only
- *               inside the SRCU read-side critical section
+ *               with revocable access
  */
 struct reset_control {
-	struct reset_controller_dev __rcu *rcdev;
-	struct srcu_struct srcu;
+	struct revocable *rcdev_revocable;
 	struct list_head list;
 	unsigned int id;
 	struct kref refcnt;
@@ -144,6 +141,10 @@ int reset_controller_register(struct reset_controller_dev *rcdev)
 			return -EINVAL;
 	}
 
+	rcdev->revocable = revocable_alloc(rcdev);
+	if (!rcdev->revocable)
+		return -ENOMEM;
+
 	if (rcdev->of_xlate)
 		rcdev->fwnode_reset_n_cells = rcdev->of_reset_n_cells;
 
@@ -164,7 +165,6 @@ int reset_controller_register(struct reset_controller_dev *rcdev)
 EXPORT_SYMBOL_GPL(reset_controller_register);
 
 static void __reset_control_release(struct kref *kref);
-static void __reset_control_free(struct reset_control *rstc);
 
 /*
  * Removes rstc from its list and drops the references on rcdev's owner module
@@ -187,7 +187,6 @@ static void reset_controller_remove(struct reset_controller_dev *rcdev,
 void reset_controller_unregister(struct reset_controller_dev *rcdev)
 {
 	struct reset_control *rstc, *pos;
-	LIST_HEAD(reset_control_head);
 
 	scoped_guard(mutex, &reset_list_mutex)
 		list_del(&rcdev->list);
@@ -197,27 +196,27 @@ void reset_controller_unregister(struct reset_controller_dev *rcdev)
 		 * Numb but don't free the remaining reset control handles that are
 		 * still held by consumers.
 		 *
-		 * Hold a temporary reference on rstc before clearing rstc->rcdev:
-		 * once rstc->rcdev is NULL, a concurrent reset_control_put_internal()
-		 * will not acquire rcdev->lock and could otherwise free rstc.
+		 * Hold a temporary reference on rstc before revocable_revoke():
+		 * once revocable_revoke() clears the resource pointer, a concurrent
+		 * reset_control_put_internal() will not acquire rcdev->lock and
+		 * could otherwise free rstc.
 		 */
-		list_for_each_entry_safe(rstc, pos, &rcdev->reset_control_head, list) {
+		list_for_each_entry(rstc, &rcdev->reset_control_head, list)
 			kref_get(&rstc->refcnt);
-			rcu_assign_pointer(rstc->rcdev, NULL);
-			list_move(&rstc->list, &reset_control_head);
-		}
 	}
 
 	/*
-	 * Run synchronize_srcu() outside rcdev->lock to avoid a circular
+	 * Run revocable_revoke() outside rcdev->lock to avoid a circular
 	 * locking dependency with paths that acquire rcdev->lock inside
-	 * the rstc->srcu read-side critical section.
+	 * the revocable access critical section.
 	 */
-	list_for_each_entry_safe(rstc, pos, &reset_control_head, list) {
-		synchronize_srcu(&rstc->srcu);
+	revocable_revoke(rcdev->revocable);
+	revocable_put(rcdev->revocable);
+
+	list_for_each_entry_safe(rstc, pos, &rcdev->reset_control_head, list) {
 		reset_controller_remove(rcdev, rstc);
 		if (kref_put(&rstc->refcnt, __reset_control_release))
-			__reset_control_free(rstc);
+			kfree(rstc);
 	}
 
 	mutex_destroy(&rcdev->lock);
@@ -438,11 +437,7 @@ int reset_control_reset(struct reset_control *rstc)
 	if (reset_control_is_array(rstc))
 		return reset_control_array_reset(rstc_to_array(rstc));
 
-	guard(srcu)(&rstc->srcu);
-
-	rcdev = srcu_dereference(rstc->rcdev, &rstc->srcu);
-	if (!rcdev)
-		return -ENODEV;
+	revocable_try_access_or_return(rstc->rcdev_revocable, rcdev);
 
 	/*
 	 * For a shared reset only the first caller runs the hardware op while
@@ -590,11 +585,7 @@ int reset_control_assert(struct reset_control *rstc)
 	if (reset_control_is_array(rstc))
 		return reset_control_array_assert(rstc_to_array(rstc));
 
-	guard(srcu)(&rstc->srcu);
-
-	rcdev = srcu_dereference(rstc->rcdev, &rstc->srcu);
-	if (!rcdev)
-		return -ENODEV;
+	revocable_try_access_or_return(rstc->rcdev_revocable, rcdev);
 
 	/*
 	 * For a shared reset the last caller runs the hardware op while the
@@ -695,11 +686,7 @@ int reset_control_deassert(struct reset_control *rstc)
 	if (reset_control_is_array(rstc))
 		return reset_control_array_deassert(rstc_to_array(rstc));
 
-	guard(srcu)(&rstc->srcu);
-
-	rcdev = srcu_dereference(rstc->rcdev, &rstc->srcu);
-	if (!rcdev)
-		return -ENODEV;
+	revocable_try_access_or_return(rstc->rcdev_revocable, rcdev);
 
 	/*
 	 * For a shared reset only the first caller runs the hardware op while
@@ -762,11 +749,7 @@ int reset_control_status(struct reset_control *rstc)
 	if (WARN_ON(IS_ERR(rstc)) || reset_control_is_array(rstc))
 		return -EINVAL;
 
-	guard(srcu)(&rstc->srcu);
-
-	rcdev = srcu_dereference(rstc->rcdev, &rstc->srcu);
-	if (!rcdev)
-		return -ENODEV;
+	revocable_try_access_or_return(rstc->rcdev_revocable, rcdev);
 
 	if (rcdev->ops->status)
 		return rcdev->ops->status(rcdev, rstc->id);
@@ -812,11 +795,7 @@ int reset_control_acquire(struct reset_control *rstc)
 	if (rstc->acquired)
 		return 0;
 
-	guard(srcu)(&rstc->srcu);
-
-	rcdev = srcu_dereference(rstc->rcdev, &rstc->srcu);
-	if (!rcdev)
-		return -ENODEV;
+	revocable_try_access_or_return(rstc->rcdev_revocable, rcdev);
 
 	scoped_guard(mutex, &rcdev->lock) {
 		list_for_each_entry(rc, &rcdev->reset_control_head, list) {
@@ -912,7 +891,6 @@ __reset_control_get_internal(struct reset_controller_dev *rcdev,
 	bool shared = flags & RESET_CONTROL_FLAGS_BIT_SHARED;
 	bool acquired = flags & RESET_CONTROL_FLAGS_BIT_ACQUIRED;
 	struct reset_control *rstc;
-	int ret;
 
 	lockdep_assert_held(&rcdev->lock);
 
@@ -943,19 +921,13 @@ __reset_control_get_internal(struct reset_controller_dev *rcdev,
 	if (!rstc)
 		return ERR_PTR(-ENOMEM);
 
-	ret = init_srcu_struct(&rstc->srcu);
-	if (ret) {
-		kfree(rstc);
-		return ERR_PTR(ret);
-	}
-
 	if (!try_module_get(rcdev->owner)) {
-		cleanup_srcu_struct(&rstc->srcu);
 		kfree(rstc);
 		return ERR_PTR(-ENODEV);
 	}
 
-	rcu_assign_pointer(rstc->rcdev, rcdev);
+	revocable_get(rcdev->revocable);
+	rstc->rcdev_revocable = rcdev->revocable;
 	list_add(&rstc->list, &rcdev->reset_control_head);
 	rstc->id = index;
 	kref_init(&rstc->refcnt);
@@ -967,34 +939,12 @@ __reset_control_get_internal(struct reset_controller_dev *rcdev,
 	return rstc;
 }
 
-/*
- * Detaches rstc from rcdev (if still attached) when refcnt reaches 0.
- * If rstc is still attached, the caller must hold rcdev->lock.
- */
 static void __reset_control_release(struct kref *kref)
 {
 	struct reset_control *rstc = container_of(kref, struct reset_control,
 						  refcnt);
-	struct reset_controller_dev *rcdev;
-
-	rcdev = rcu_replace_pointer(rstc->rcdev, NULL, true);
-	if (rcdev) {
-		lockdep_assert_held(&rcdev->lock);
-		reset_controller_remove(rcdev, rstc);
-	}
-
 	mutex_destroy(&rstc->shared_lock);
-}
-
-/*
- * Must be called outside the rstc->srcu read-side critical section after
- * kref_put(..., __reset_control_release) returns true.
- */
-static void __reset_control_free(struct reset_control *rstc)
-{
-	synchronize_srcu(&rstc->srcu);
-	cleanup_srcu_struct(&rstc->srcu);
-	kfree(rstc);
+	revocable_put(rstc->rcdev_revocable);
 }
 
 static void reset_control_put_internal(struct reset_control *rstc)
@@ -1005,19 +955,19 @@ static void reset_control_put_internal(struct reset_control *rstc)
 	if (IS_ERR_OR_NULL(rstc))
 		return;
 
-	scoped_guard(srcu, &rstc->srcu) {
-		rcdev = srcu_dereference(rstc->rcdev, &rstc->srcu);
-		if (rcdev) {
-			guard(mutex)(&rcdev->lock);
-			ret = kref_put(&rstc->refcnt, __reset_control_release);
-		} else {
-			/* Already detached from rcdev. */
-			ret = kref_put(&rstc->refcnt, __reset_control_release);
-		}
+	revocable_try_access_with(rstc->rcdev_revocable, rcdev);
+	if (rcdev) {
+		guard(mutex)(&rcdev->lock);
+		ret = kref_put(&rstc->refcnt, __reset_control_release);
+		if (ret)
+			reset_controller_remove(rcdev, rstc);
+	} else {
+		/* Already detached from rcdev. */
+		ret = kref_put(&rstc->refcnt, __reset_control_release);
 	}
 
 	if (ret)
-		__reset_control_free(rstc);
+		kfree(rstc);
 }
 
 static void reset_gpio_aux_device_release(struct device *dev)
diff --git a/include/linux/reset-controller.h b/include/linux/reset-controller.h
index 587fb57c2c52..4fe6c8a49e05 100644
--- a/include/linux/reset-controller.h
+++ b/include/linux/reset-controller.h
@@ -28,6 +28,7 @@ struct reset_control_ops {
 struct module;
 struct device_node;
 struct of_phandle_args;
+struct revocable;
 
 /**
  * struct reset_controller_dev - reset controller entity that might
@@ -51,6 +52,7 @@ struct of_phandle_args;
  *             serialize the shared reset, assert and deassert paths under a
  *             mutex
  * @lock: protects the reset control list from concurrent access
+ * @revocable: revocable provider handle for itself
  */
 struct reset_controller_dev {
 	const struct reset_control_ops *ops;
@@ -69,6 +71,7 @@ struct reset_controller_dev {
 	unsigned int nr_resets;
 	bool can_sleep;
 	struct mutex lock;
+	struct revocable *revocable;
 };
 
 #if IS_ENABLED(CONFIG_RESET_CONTROLLER)
-- 
2.53.0

