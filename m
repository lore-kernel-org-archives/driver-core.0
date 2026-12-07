Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614603;
	b=zMfKyGCgJgNsDL1weVmTyQOuBFGtqr0aR/148sTgDjF6bH3caToHy6rfN9VLsW4SJppi
	 NfDjQjijf/xcb68dZmNaCWOUMXJYxGSHs/gpETqhlYUZhi7Tkrpf1UQdD6zWl2s2xv0n9
	 akCklvA/jsmUiJeVXBQpRTCJCXBGFM8nmYLsqeBpqucIm9xyKjd3MgJcUKAcfPzSC2LyH
	 WQKeAMuMkVeGd1O1LXd0TOQdo+EpaDtmXnX0t82JdIvgXOmUSnbV86G9pfAw73SNzVZpc
	 dyU3PIkn5nbdfBBVC0VMS3ddJkHhdG4scJetZotYGUj3RiZeaOqSSz1RcwCcia9kkXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+cFfaZNVl+HSQ2ZZVOXOauUXWsHzqp94tH3stg5SGfI=;
	b=uVj8AgmQgY2AGJDRVlhpN/P9xoe75lPZZndw48GO/DADGsPs8MY5iZ0a8TdXVwFJ4Tz0
	 Vuufz6uFWxt6pS2SrxEQJZbJBtjuI30IYWK45j73mJHL+8TlrDoS1lQB2O0DcaEj7Xusr
	 vQ7s5+L2ZvL2FZwo0uJM+B3A3c2gRIDgsJj3ZMcZ/Ii4lidHDbARJmt852oTbkJgzEvJl
	 GnXPK90fhh9+5YLxQvGt4MiS9adxGdu9DFZE4j3fWRv00yJZNUEqWQWooGWhAcZcQ+y65
	 Iqi9ndnbIewj9DBmdtpZ9HB7mfWRNWSN4Axm/JQCVWbzpeWGMzGWw3Sz0A1CCWME1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TscgRHtn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDE8606A31F;
	Mon,  7 Dec 2026 03:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TscgRHtn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C721F0093B;
	Mon,  7 Dec 2026 03:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614603;
	bh=+cFfaZNVl+HSQ2ZZVOXOauUXWsHzqp94tH3stg5SGfI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TscgRHtn6hsP16ichB8AYaFpYcu3ZecjdhUF6z8uuyaRlOrn/vFzqIWdpqtPC4+yW
	 nxDmki6yHxvJyx0K303bElDCAAXzjW9ZEA09/dUxst+NzQAxAcW49iwzoTP+ldBzeh
	 JqkPeiJhaV6bh40LU7/YWxsHxfHhwfpYpo4ehOFEz0+xaCn2IWb5rFz1QOIj/4E43P
	 4kgMqr/OC27NdOOpqWm11r1o6xcS1v/S5YvIKe240wbx8Rrcq7EBKTK0Sw19TspURb
	 NDkbYRK1QYIxD+kEKBJJvn22nKAn3Mt1HzFKyqbRno6SS6Xojpj3TkQB7ejm0hRm2o
	 fVxkIxxI6OvmA==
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
	tzungbi@kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v17 1/4] revocable: Revocable resource management
Date: Mon,  7 Dec 2026 11:36:09 +0800
Message-ID: <20261207033612.161242-2-tzungbi@kernel.org>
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

The "revocable" mechanism is a synchronization primitive designed to
manage safe access to resources that can be asynchronously removed or
invalidated.  Its primary purpose is to prevent Use-After-Free (UAF)
errors when interacting with resources whose lifetimes are not
guaranteed to outlast their consumers.

This is particularly useful in systems where resources can disappear
unexpectedly, such as those provided by hot-pluggable devices like
USB.  When a consumer holds a reference to such a resource, the
underlying device might be removed, causing the resource's memory to
be freed.  Subsequent access attempts by the consumer would then lead
to UAF errors.

Revocable addresses this by providing a form of "weak reference" and
a controlled access method.  It allows a resource consumer to safely
attempt to access the resource.  The mechanism guarantees that any
access granted is valid for the duration of its use.  If the resource
has already been revoked (i.e., freed), the access attempt will fail
safely, typically by returning NULL, instead of causing a crash.

It uses a provider/consumer model built on Sleepable RCU (SRCU) to
guarantee safe memory access:

- A resource provider, such as a driver for a hot-pluggable device,
  initializes a struct revocable with a pointer to the resource.
  The provider handle can either be embedded in another structure
  or dynamically allocated on the heap.

- A resource consumer that wants to access the resource allocates a
  struct revocable_handle containing a reference to the provider.

- To access the resource, the consumer uses revocable_try_access().
  This function enters an SRCU read-side critical section and returns
  the pointer to the resource.  If the provider has already freed the
  resource, it returns NULL.  After use, the consumer calls
  revocable_withdraw_access() to exit the SRCU critical section.  There
  are some macro level helpers for doing that.

  The API provides the following contract:

  - revocable_try_access() can be safely called from both process and
    atomic contexts.
  - It is permitted to sleep within the critical section established
    between revocable_try_access() and revocable_withdraw_access().
  - revocable_try_access() and the matching revocable_withdraw_access()
    must occur in the same context.  For example, it is illegal to
    invoke revocable_withdraw_access() in an irq handler if the matching
    revocable_try_access() was invoked in process context.

- When the provider needs to remove the resource, it calls
  revocable_revoke().  This function sets the internal resource
  pointer to NULL and then calls synchronize_srcu() to wait for all
  current readers to finish before the resource can be completely torn
  down.

Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
---
Test:
$ make O=build SPHINXDIRS=driver-api/driver-model/ htmldocs
$ python3 -m http.server --directory \
        build/Documentation/output/driver-api/driver-model/
---
v17:
- Address Sashiko review:
  - https://lore.kernel.org/all/sashiko-outbox-243373@kernel.org
  - Fix kernel-doc of revocable_init().
    - Verified by:
      - ./scripts/kernel-doc -N -Wall drivers/base/revocable.c
  - Correct for Clang context analyzer:
    - __acquires() -> __acquires_shared().
    - __releases() -> __releases_shared().
    - Use __cleanup() instead of __free() the context analysis knows
      the lock releases on scope exit.
    - Verified by:
      - make LLVM=-23 O=build defconfig
      - make LLVM=-23 CONTEXT_ANALYSIS=y O=build drivers/base/revocable.o
      - make LLVM=-23 CONTEXT_ANALYSIS=y O=build \
                  drivers/base/test/revocable-test.o

v16: https://lore.kernel.org/all/20261201130303.14530-2-tzungbi@kernel.org
- No changes.

v15: https://lore.kernel.org/all/20261102161710.24076-2-tzungbi@kernel.org
- No changes.

v14: https://lore.kernel.org/all/20261011121246.162759-2-tzungbi@kernel.org
- Add Tested-by tag.
- Rename:
  - revocable_deinit() -> revocable_destroy().
  - revocable_handle_deinit() -> revocable_handle_destroy().
- revocable_alloc() now holds 1 initial reference instead of 2.
- revocable_revoke() only invalidates the resource;  it doesn't drop the
  reference count now.  An explicit revocable_put() is required if the
  handle is dynamically allocated.

v13: https://lore.kernel.org/all/20260912123529.7951-2-tzungbi@kernel.org
- Invert flag "embedded" -> "dynamic" so that "embedded" looks like
  default one since it has concrete user.
- Embedded allocation:
  - Don't work with kref as it's meaningless to embedded provider
    handle.
  - Introduce revocable_deinit() to clean up.
  - Cache 'dynamic' flag in struct revocable_handle so that it doesn't
    rely on the memory from the container of struct revocable.
- Dynamic allocation:
  - Defer cleanup to a workqueue to prevent sleeping-in-atomic panics.

v12: https://lore.kernel.org/all/20260908134223.13638-2-tzungbi@kernel.org
- Rebase onto next-20260907.
- Fix "struct revocable_consumer" -> "struct revocable_handle" in the
  commit message.
- Add "Documentation/driver-api/driver-model/revocable.rst" to
  MAINTAINERS.

v11: https://lore.kernel.org/all/20260513091043.6766-2-tzungbi@kernel.org
- Add Reviewed-by and Tested-by tags.

v10: https://lore.kernel.org/all/20260508105448.31799-2-tzungbi@kernel.org
- Drop unused header.
- Unify handling of embedded and dynamic allocation.
- Rename:
  - struct revocable_consumer -> struct revocable_handle.
  - revocable_init() -> revocable_handle_init().
  - revocable_deinit() -> revocable_handle_deinit().
  - revocable_embed_init() -> revocable_init().

v9: https://lore.kernel.org/all/20260427135841.96266-2-tzungbi@kernel.org
- Add revocable_embed_init() and revocable_embed_destroy() for embedded
  resource provider per
  https://lore.kernel.org/all/CAMRc=MehkJc-js=Wk9vBAcXOpazqjtYDLPUEhmbN8U7Wu2YpgA@mail.gmail.com

v8: https://lore.kernel.org/all/20260213092307.858908-2-tzungbi@kernel.org
- Squash:
  - fdeb3ca3cca8 revocable: Remove redundant synchronize_srcu() call
  - 4d7dc4d1a62d revocable: Fix races in revocable_alloc() using RCU
  - 377563ce0653 revocable: fix SRCU index corruption by requiring caller-provided storage
- Rename macro names:
  - REVOCABLE_TRY_ACCESS_WITH() -> revocable_try_access_with().
  - REVOCABLE_TRY_ACCESS_SCOPED() -> revocable_try_access_with_scoped().
- Rename terminologies as now normal users should only "see" provider
  handles, using a shorter name for provider handle to echo the main
  concept.
  - struct revocable -> struct revocable_consumer.
  - struct revocable_provider -> struct revocable.
  - revocable_provider_alloc() -> revocable_alloc().
  - revocable_provider_revoke() -> revocable_revoke().
- New APIs:
  - revocable_get().
  - revocable_put().
  - revocable_try_access_or_return_err().
  - revocable_try_access_or_return().
  - revocable_try_access_or_return_void().
  - revocable_try_access_or_return_err_scoped().
  - revocable_try_access_or_return_scoped().
  - revocable_try_access_or_void_scoped().
  - revocable_try_access_or_skip_scoped().
- Add API contract that revocable_try_access() works from process and
  atomic context while also allowing sleeping inside the critical
  sections.
- Add revocable.h to the DRIVER CORE entry in MAINTAINERS.

v7: https://lore.kernel.org/all/20260116080235.350305-2-tzungbi@kernel.org
- "2025" -> "2026" in copyright.
- Documentation/
  - Rephrase section "Revocable vs. Devres (devm)".
  - Include sections for struct revocable_provider and struct revocable.
- Minor rename: "revocable" -> "access_rev" for DEFINE_FREE().
- Add Acked-by tag.

v6: https://lore.kernel.org/all/20251106152330.11733-2-tzungbi@kernel.org
- Rename REVOCABLE_TRY_ACCESS_WITH() -> REVOCABLE_TRY_ACCESS_SCOPED().
- Add new REVOCABLE_TRY_ACCESS_WITH().
- Remove Acked-by tags as the API names changed a bit.

v5: https://lore.kernel.org/all/20251016054204.1523139-2-tzungbi@kernel.org
- No changes.

v4: https://lore.kernel.org/all/20250923075302.591026-2-tzungbi@kernel.org
- Rename:
  - revocable_provider_free() -> revocable_provider_revoke().
  - REVOCABLE() -> REVOCABLE_TRY_ACCESS_WITH().
  - revocable_release() -> revocable_withdraw_access().
- rcu_dereference() -> srcu_dereference() to fix a warning from lock debugging.
- Move most docs to kernel-doc, include them in Documentation/, and modify the
  commit message accordingly.
- Fix some doc errors.
- Add Acked-by tags.

v3: https://lore.kernel.org/all/20250912081718.3827390-2-tzungbi@kernel.org
- No changes.

v2: https://lore.kernel.org/all/20250820081645.847919-2-tzungbi@kernel.org
- Rename "ref_proxy" -> "revocable".
- Add introduction in kernel-doc format in revocable.c.
- Add MAINTAINERS entry.
- Add copyright.
- Move from lib/ to drivers/base/.
- EXPORT_SYMBOL() -> EXPORT_SYMBOL_GPL().
- Add Documentation/.
- Rename _get() -> try_access(); _put() -> release().
- Fix a sparse warning by removing the redundant __rcu annotations.
- Fix a sparse warning by adding __acquires() and __releases() annotations.

v1: https://lore.kernel.org/all/20250814091020.1302888-2-tzungbi@kernel.org
---
 .../driver-api/driver-model/index.rst         |   1 +
 .../driver-api/driver-model/revocable.rst     | 440 ++++++++++++++++++
 MAINTAINERS                                   |  10 +
 drivers/base/Makefile                         |   2 +-
 drivers/base/revocable.c                      | 307 ++++++++++++
 include/linux/revocable.h                     | 222 +++++++++
 6 files changed, 981 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/driver-api/driver-model/revocable.rst
 create mode 100644 drivers/base/revocable.c
 create mode 100644 include/linux/revocable.h

diff --git a/Documentation/driver-api/driver-model/index.rst b/Documentation/driver-api/driver-model/index.rst
index abeb4b36636b..cc90b20bb192 100644
--- a/Documentation/driver-api/driver-model/index.rst
+++ b/Documentation/driver-api/driver-model/index.rst
@@ -14,3 +14,4 @@ Driver Model
    overview
    platform
    porting
+   revocable
diff --git a/Documentation/driver-api/driver-model/revocable.rst b/Documentation/driver-api/driver-model/revocable.rst
new file mode 100644
index 000000000000..49a6f44a18d7
--- /dev/null
+++ b/Documentation/driver-api/driver-model/revocable.rst
@@ -0,0 +1,440 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+==============================
+Revocable Resource Management
+==============================
+
+Overview
+========
+
+.. kernel-doc:: drivers/base/revocable.c
+   :doc: Overview
+
+Revocable vs. Devres (devm)
+===========================
+
+Revocable and Devres address different problems in resource management:
+
+*   **Devres:** Primarily addresses **resource leaks**.  The lifetime of the
+    resources is tied to the lifetime of the device.  The resource is
+    automatically freed when the device is unbound.  This cleanup happens
+    irrespective of any potential active users.
+
+*   **Revocable:** Primarily addresses **invalid memory access**,
+    such as Use-After-Free (UAF).  It's an independent synchronization
+    primitive that decouples consumer access from the resource's actual
+    presence.  Consumers interact with a "revocable object" (an intermediary),
+    not the underlying resource directly.  This revocable object persists as
+    long as there are active references to it from consumer handles.
+
+**Key Distinctions & How They Complement Each Other:**
+
+1.  **Reference Target:** Consumers hold a reference to the *revocable object*,
+    not the encapsulated resource itself.
+
+2.  **Resource Lifetime vs. Access:** The underlying resource's lifetime is
+    independent of the number of references to the revocable object.  The
+    resource can be freed at any point.  A common scenario is the resource
+    being freed by `devres` when the providing device is unbound.
+
+3.  **Safe Access:** Revocable provides a safe way to attempt access.  Before
+    using the resource, a consumer uses the Revocable API (e.g.,
+    revocable_try_access()).  This function checks if the resource is still
+    valid.  It returns a pointer to the resource only if it hasn't been
+    revoked; otherwise, it returns NULL.  This prevents UAF by providing a
+    clear signal that the resource is gone.
+
+4.  **Complementary Usage:** `devres` and Revocable work well together.
+    `devres` can handle the automatic allocation and deallocation of a
+    resource tied to a device.  The Revocable mechanism can be layered on top
+    to provide safe access for consumers whose lifetimes might extend beyond
+    the provider device's lifetime.  For instance, a userspace program might
+    keep a character device file open even after the physical device has been
+    removed.  In this case:
+
+    *   `devres` frees the device-specific resource upon unbinding.
+    *   The Revocable mechanism ensures that any subsequent operations on the
+        open file handle, which attempt to access the now-freed resource,
+        will fail gracefully (e.g., revocable_try_access() returns NULL)
+        instead of causing a UAF.
+
+In summary, `devres` ensures resources are *released* to prevent leaks, while
+the Revocable mechanism ensures that attempts to *access* these resources are
+done safely, even if the resource has been released.
+
+API and Usage
+=============
+
+For Resource Providers
+----------------------
+
+There are two ways to manage the resource provider handle (``struct revocable``):
+
+Embedded Allocation
+~~~~~~~~~~~~~~~~~~~
+
+If the ``struct revocable`` can be embedded within a parent kernel object
+(e.g., a foo_device struct), this method can be simpler as the lifetime is
+inherently tied to the parent.
+
+*   **Initialization:** Declare a ``struct revocable`` within your parent
+    structure and initialize it with revocable_init().
+*   **Revocation:** Call revocable_revoke() when the resource is going away.
+    This sets the resource pointer to NULL and waits for active readers to
+    complete.
+*   **Cleanup:** The owner *must* call revocable_destroy() during the parent
+    object's teardown process.  This cleans up internal resources like the SRCU
+    domain.  The memory for the ``struct revocable`` is freed when the parent
+    object is freed.
+
+Dynamic Allocation
+~~~~~~~~~~~~~~~~~~
+
+If the lifetime of the ``struct revocable`` is not tied to another specific
+kernel object, or if multiple independent consumers need to hold references,
+dynamic allocation should be used.
+
+*   **Creation:** Use revocable_alloc() to allocate and initialize with an
+    initial reference count of 1.
+*   **Ownership:** The caller owns the initial reference.  Additional
+    references can be acquired via revocable_get().
+*   **Revocation:** Call revocable_revoke() when the resource is going away.
+    This sets the resource pointer to NULL and waits for active readers to
+    complete.
+*   **Cleanup:** Call revocable_put() to drop a reference when the handle is
+    no longer needed.  The memory is freed automatically when the last
+    reference is dropped.
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_init
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_destroy
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_alloc
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_get
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_put
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_revoke
+
+Example Usage (Embedded Allocation)
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    struct foo_device {
+        struct device dev;
+        struct revocable rev;
+        ...
+    };
+
+    static void foo_device_release(struct device *dev)
+    {
+        struct foo_device *foo_dev = container_of(dev, struct foo_device, dev);
+
+        // Cleanup the embedded revocable internal state once no consumers remain.
+        revocable_destroy(&foo_dev->rev);
+        kfree(foo_dev);
+    }
+
+    int foo_device_probe(struct device *dev)
+    {
+        struct foo_device *foo_dev;
+        void *res;
+        int ret;
+
+        foo_dev = kzalloc(sizeof(*foo_dev), GFP_KERNEL);
+        if (!foo_dev)
+            return -ENOMEM;
+
+        // Acquire the actual resource.
+        res = ...(...);
+
+        // Initialize the embedded revocable.
+        ret = revocable_init(&foo_dev->rev, res);
+        if (ret) {
+            kfree(foo_dev);
+            return ret;
+        }
+
+        device_initialize(&foo_dev->dev);
+        foo_dev->dev.release = foo_device_release;
+
+        dev_set_drvdata(dev, foo_dev);
+        // ... further device setup ...
+        return 0;
+    }
+
+    void foo_device_remove(struct device *dev)
+    {
+        struct foo_device *foo_dev = dev_get_drvdata(dev);
+
+        revocable_revoke(&foo_dev->rev);
+        put_device(&foo_dev->dev);
+    }
+
+    // Consumer side would use revocable_try_access_* macros on &foo_dev->rev.
+
+Example Usage (Dynamic Allocation)
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    struct foo_device {
+        struct revocable *rev;
+        ...
+    };
+
+    int foo_device_probe(struct device *dev)
+    {
+        struct foo_device *foo_dev;
+        void *res;
+        int ret;
+
+        foo_dev = devm_kzalloc(dev, sizeof(*foo_dev), GFP_KERNEL);
+        if (!foo_dev)
+            return -ENOMEM;
+
+        // Acquire the actual resource.
+        res = ...(...);
+
+        // Allocate the revocable handle.
+        foo_dev->rev = revocable_alloc(res);
+        if (!foo_dev->rev)
+            return -ENOMEM;
+
+        dev_set_drvdata(dev, foo_dev);
+        // ... further device setup ...
+        return 0;
+    }
+
+    void foo_device_remove(struct device *dev)
+    {
+        struct foo_device *foo_dev = dev_get_drvdata(dev);
+
+        revocable_revoke(foo_dev->rev);
+        revocable_put(foo_dev->rev);
+    }
+
+    // Consumer side would use revocable_try_access_* macros on foo_dev->rev.
+
+For Resource Consumers
+----------------------
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_handle
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_handle_init
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_handle_destroy
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_try_access
+
+.. kernel-doc:: drivers/base/revocable.c
+   :identifiers: revocable_withdraw_access
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_with
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        revocable_try_access_with(rev, res);
+        // Always check if the resource is valid.
+        if (!res) {
+            pr_warn("Resource is not available\n");
+            return -EAGAIN;
+        }
+
+        // 'res' is guaranteed to be valid until this function exits.
+        do_something_with(res);
+        return 0;
+    } // revocable_withdraw_access() is automatically called here.
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_return_err
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        // Returns -ENXIO if access fails.
+        revocable_try_access_or_return_err(rev, res, -ENXIO);
+
+        // 'res' is guaranteed to be valid if we reach here.
+        do_something_with(res);
+        return 0;
+    } // revocable_withdraw_access() is automatically called here.
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_return
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        // Returns -ENODEV if access fails.
+        revocable_try_access_or_return(rev, res);
+
+        // 'res' is guaranteed to be valid if we reach here.
+        do_something_with(res);
+        return 0;
+    } // revocable_withdraw_access() is automatically called here.
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_return_void
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    void consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        // Returns earlier if access fails.
+        revocable_try_access_or_return_void(rev, res);
+
+        // 'res' is guaranteed to be valid if we reach here.
+        do_something_with(res);
+    } // revocable_withdraw_access() is automatically called here.
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_with_scoped
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        revocable_try_access_with_scoped(rev, res) {
+            // Always check if the resource is valid.
+            if (!res) {
+                pr_warn("Resource is not available\n");
+                return -EAGAIN;
+            }
+
+            // 'res' is valid for the rest of this block.
+            do_something_with(res);
+        }
+        // revocable_withdraw_access() is automatically called here.
+
+        return 0;
+    }
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_return_err_scoped
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        // Returns -ENXIO if access fails.
+        revocable_try_access_or_return_err_scoped(rev, res, -ENXIO) {
+            // 'res' is guaranteed to be valid in this block.
+            do_something_with(res);
+        }
+        // revocable_withdraw_access() is automatically called here.
+
+        return 0; // Only reached if resource was accessed.
+    }
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_return_scoped
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        // Returns -ENODEV if access fails.
+        revocable_try_access_or_return_scoped(rev, res) {
+            // 'res' is guaranteed to be valid in this block.
+            do_something_with(res);
+        }
+        // revocable_withdraw_access() is automatically called here.
+
+        return 0; // Only reached if resource was accessed.
+    }
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_return_void_scoped
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    void consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        // Returns earlier if access fails.
+        revocable_try_access_or_return_void_scoped(rev, res) {
+            // 'res' is guaranteed to be valid in this block.
+            do_something_with(res);
+        }
+        // revocable_withdraw_access() is automatically called here.
+    }
+
+.. kernel-doc:: include/linux/revocable.h
+   :identifiers: revocable_try_access_or_skip_scoped
+
+Example Usage
+~~~~~~~~~~~~~
+
+.. code-block:: c
+
+    int consumer_use_resource(struct revocable *rev)
+    {
+        struct foo_resource *res;
+
+        revocable_try_access_or_skip_scoped(rev, res) {
+            // This block is ONLY entered if 'res' is not NULL.
+            do_something_with(res);
+        }
+        // revocable_withdraw_access() is automatically called here.
+
+        return 0;
+    }
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..7b4fe6131c40 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8244,6 +8244,7 @@ F:	include/linux/fwnode.h
 F:	include/linux/kobj*
 F:	include/linux/ksysfs.h
 F:	include/linux/property.h
+F:	include/linux/revocable.h
 F:	include/linux/sys_soc.h
 F:	include/linux/sysfs.h
 F:	kernel/ksysfs.c
@@ -24378,6 +24379,15 @@ F:	include/uapi/linux/rseq.h
 F:	kernel/rseq.c
 F:	tools/testing/selftests/rseq/
 
+REVOCABLE RESOURCE MANAGEMENT
+M:	Tzung-Bi Shih <tzungbi@kernel.org>
+L:	driver-core@lists.linux.dev
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git
+F:	Documentation/driver-api/driver-model/revocable.rst
+F:	drivers/base/revocable.c
+F:	include/linux/revocable.h
+
 RFKILL
 M:	Johannes Berg <johannes@sipsolutions.net>
 L:	linux-wireless@vger.kernel.org
diff --git a/drivers/base/Makefile b/drivers/base/Makefile
index 435710f643a5..43723162379e 100644
--- a/drivers/base/Makefile
+++ b/drivers/base/Makefile
@@ -6,7 +6,7 @@ obj-y			:= component.o core.o bus.o dd.o syscore.o \
 			   cpu.o firmware.o init.o map.o devres.o \
 			   attribute_container.o transport_class.o \
 			   topology.o container.o property.o cacheinfo.o \
-			   swnode.o faux.o
+			   swnode.o faux.o revocable.o
 obj-$(CONFIG_AUXILIARY_BUS) += auxiliary.o
 obj-$(CONFIG_DEVTMPFS)	+= devtmpfs.o
 obj-y			+= power/
diff --git a/drivers/base/revocable.c b/drivers/base/revocable.c
new file mode 100644
index 000000000000..64ebd2e7411e
--- /dev/null
+++ b/drivers/base/revocable.c
@@ -0,0 +1,307 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright 2026 Google LLC
+ *
+ * Revocable resource management
+ */
+
+#include <linux/kref.h>
+#include <linux/revocable.h>
+#include <linux/slab.h>
+#include <linux/srcu.h>
+
+/**
+ * DOC: Overview
+ *
+ * The "revocable" mechanism is a synchronization primitive designed to
+ * manage safe access to resources that can be asynchronously removed or
+ * invalidated.  Its primary purpose is to prevent Use-After-Free (UAF)
+ * errors when interacting with resources whose lifetimes are not
+ * guaranteed to outlast their consumers.
+ *
+ * This is particularly useful in systems where resources can disappear
+ * unexpectedly, such as those provided by hot-pluggable devices like
+ * USB.  When a consumer holds a reference to such a resource, the
+ * underlying device might be removed, causing the resource's memory to
+ * be freed.  Subsequent access attempts by the consumer would then lead
+ * to UAF errors.
+ *
+ * Revocable addresses this by providing a form of "weak reference" and
+ * a controlled access method.  It allows a resource consumer to safely
+ * attempt to access the resource.  The mechanism guarantees that any
+ * access granted is valid for the duration of its use.  If the resource
+ * has already been revoked (i.e., freed), the access attempt will fail
+ * safely, typically by returning NULL, instead of causing a crash.
+ *
+ * It uses a provider/consumer model built on Sleepable RCU (SRCU) to
+ * guarantee safe memory access:
+ *
+ * - A resource provider, such as a driver for a hot-pluggable device,
+ *   initializes a struct revocable with a pointer to the resource.
+ *   The provider handle can either be embedded in another structure
+ *   or dynamically allocated on the heap.
+ *
+ * - A resource consumer that wants to access the resource allocates a
+ *   struct revocable_handle containing a reference to the provider.
+ *
+ * - To access the resource, the consumer uses revocable_try_access().
+ *   This function enters an SRCU read-side critical section and returns
+ *   the pointer to the resource.  If the provider has already freed the
+ *   resource, it returns NULL.  After use, the consumer calls
+ *   revocable_withdraw_access() to exit the SRCU critical section.  There
+ *   are some macro level helpers for doing that.
+ *
+ *   The API provides the following contract:
+ *
+ *   - revocable_try_access() can be safely called from both process and
+ *     atomic contexts.
+ *   - It is permitted to sleep within the critical section established
+ *     between revocable_try_access() and revocable_withdraw_access().
+ *   - revocable_try_access() and the matching revocable_withdraw_access()
+ *     must occur in the same context.  For example, it is illegal to
+ *     invoke revocable_withdraw_access() in an irq handler if the matching
+ *     revocable_try_access() was invoked in process context.
+ *
+ * - When the provider needs to remove the resource, it calls
+ *   revocable_revoke().  This function sets the internal resource
+ *   pointer to NULL and then calls synchronize_srcu() to wait for all
+ *   current readers to finish before the resource can be completely torn
+ *   down.
+ */
+
+/**
+ * revocable_init() - Initialize struct revocable.
+ * @rev: The pointer of resource provider.
+ * @res: The pointer of resource.
+ *
+ * This initializes a resource provider handle embedded within another struct.
+ *
+ * Return: 0 on success; negative on errors.
+ */
+int revocable_init(struct revocable *rev, void *res)
+{
+	int ret;
+
+	ret = init_srcu_struct(&rev->srcu);
+	if (ret)
+		return ret;
+
+	rev->dynamic = false;
+	RCU_INIT_POINTER(rev->res, res);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(revocable_init);
+
+/**
+ * revocable_destroy() - Destroy struct revocable.
+ * @rev: The pointer of resource provider.
+ *
+ * This destroys a resource provider handle embedded within another struct.
+ */
+void revocable_destroy(struct revocable *rev)
+{
+	cleanup_srcu_struct(&rev->srcu);
+}
+EXPORT_SYMBOL_GPL(revocable_destroy);
+
+/**
+ * revocable_alloc() - Allocate struct revocable.
+ * @res: The pointer of resource.
+ *
+ * This allocates a resource provider handle with an initial reference count
+ * of 1.  On success, the caller owns the initial reference and must call
+ * revocable_put() to drop it when done.
+ *
+ * Additional references can be acquired and released with revocable_get()
+ * and revocable_put().
+ *
+ * Return: The pointer of struct revocable.  NULL on errors.
+ */
+struct revocable *revocable_alloc(void *res)
+{
+	struct revocable *rev;
+	int ret;
+
+	rev = kzalloc_obj(*rev);
+	if (!rev)
+		return NULL;
+
+	ret = revocable_init(rev, res);
+	if (ret) {
+		kfree(rev);
+		return NULL;
+	}
+
+	rev->dynamic = true;
+	kref_init(&rev->kref);
+	return rev;
+}
+EXPORT_SYMBOL_GPL(revocable_alloc);
+
+/**
+ * revocable_get() - Increment the reference count of the provider handle.
+ * @rev: The pointer of resource provider.
+ *
+ * (Only for dynamically allocated provider handles)
+ * This increments the reference count of @rev.
+ */
+void revocable_get(struct revocable *rev)
+{
+	if (!rev->dynamic)
+		return;
+	kref_get(&rev->kref);
+}
+EXPORT_SYMBOL_GPL(revocable_get);
+
+static void revocable_release_worker(struct work_struct *work)
+{
+	struct revocable *rev = container_of(work, typeof(*rev), release_work);
+
+	revocable_destroy(rev);
+	kfree(rev);
+}
+
+static void revocable_release(struct kref *kref)
+{
+	struct revocable *rev = container_of(kref, typeof(*rev), kref);
+
+	/*
+	 * Defer cleanup to a process context safely, because the final
+	 * kref_put() might happen in an atomic context which is unsafe for
+	 * cleanup_srcu_struct().
+	 */
+	INIT_WORK(&rev->release_work, revocable_release_worker);
+	schedule_work(&rev->release_work);
+}
+
+/**
+ * revocable_put() - Decrement the reference count of the provider handle.
+ * @rev: The pointer of resource provider.
+ *
+ * (Only for dynamically allocated provider handles)
+ * This drops a reference to the resource provider.  If it is the final
+ * reference, revocable_release() will be called to free the handle and its
+ * internal resources.
+ */
+void revocable_put(struct revocable *rev)
+{
+	if (!rev->dynamic)
+		return;
+	kref_put(&rev->kref, revocable_release);
+}
+EXPORT_SYMBOL_GPL(revocable_put);
+
+/**
+ * revocable_revoke() - Revoke the managed resource.
+ * @rev: The pointer of resource provider.
+ *
+ * This invalidates the resource by setting `(struct revocable *)->res` to NULL
+ * to indicate the resource has gone.
+ */
+void revocable_revoke(struct revocable *rev)
+{
+	rcu_assign_pointer(rev->res, NULL);
+	synchronize_srcu(&rev->srcu);
+}
+EXPORT_SYMBOL_GPL(revocable_revoke);
+
+/**
+ * revocable_handle_init() - Initialize struct revocable_handle.
+ * @rev: The pointer of resource provider.
+ * @rh: The pointer of resource_handle.
+ *
+ * This initializes a handle owned by the consumer.
+ *
+ * (Only for dynamically allocated provider handles)
+ * This holds a reference to the resource provider.
+ */
+void revocable_handle_init(struct revocable *rev, struct revocable_handle *rh)
+{
+	rh->rev = rev;
+	/*
+	 * Cache @rev->dynamic so revocable_handle_destroy() does not need to
+	 * dereference @rh->rev, which may already be freed if @rev is embedded.
+	 */
+	rh->dynamic = rev->dynamic;
+
+	if (!rh->dynamic)
+		return;
+
+	kref_get(&rev->kref);
+}
+EXPORT_SYMBOL_GPL(revocable_handle_init);
+
+/**
+ * revocable_handle_destroy() - Destroy struct revocable_handle.
+ * @rh: The pointer of resource_handle.
+ *
+ * (Only for dynamically allocated provider handles)
+ * This drops a reference to the resource provider.  If it is the final
+ * reference, revocable_release() will be called to free the handle and its
+ * internal resources.
+ */
+void revocable_handle_destroy(struct revocable_handle *rh)
+{
+	/*
+	 * For an embedded @rh->rev, no kref is held, so the provider may free
+	 * @rh->rev as soon as revocable_withdraw_access() exits the SRCU
+	 * critical section.  Check the cached @rh->dynamic flag to avoid
+	 * dereferencing a potentially freed @rh->rev.
+	 */
+	if (!rh->dynamic)
+		return;
+
+	kref_put(&rh->rev->kref, revocable_release);
+}
+EXPORT_SYMBOL_GPL(revocable_handle_destroy);
+
+/**
+ * revocable_try_access() - Try to access the resource.
+ * @rh: The pointer of resource_handle.
+ *
+ * This tries to de-reference to the resource and enters a SRCU critical
+ * section.
+ *
+ * The function is safe to be called from both process and atomic contexts.
+ * While holding the access (i.e. before calling revocable_withdraw_access()),
+ * the caller is allowed to sleep.
+ *
+ * Note that revocable_try_access() and the matching
+ * revocable_withdraw_access() must occur in the same context.  For example, it
+ * is illegal to invoke revocable_withdraw_access() in an irq handler if the
+ * matching revocable_try_access() was invoked in process context.
+ *
+ * Return: The pointer to the resource.  NULL if the resource has gone.
+ */
+void *revocable_try_access(struct revocable_handle *rh)
+	__acquires_shared(&rh->rev->srcu)
+{
+	struct revocable *rev = rh->rev;
+
+	rh->idx = srcu_read_lock(&rev->srcu);
+	return srcu_dereference(rev->res, &rev->srcu);
+}
+EXPORT_SYMBOL_GPL(revocable_try_access);
+
+/**
+ * revocable_withdraw_access() - Stop accessing to the resource.
+ * @rh: The pointer of resource_handle.
+ *
+ * Call this function to indicate the resource is no longer used.  It exits
+ * the SRCU critical section.
+ *
+ * The function is safe to be called from both process and atomic contexts.
+ *
+ * Note that revocable_try_access() and the matching
+ * revocable_withdraw_access() must occur in the same context.  For example, it
+ * is illegal to invoke revocable_withdraw_access() in an irq handler if the
+ * matching revocable_try_access() was invoked in process context.
+ */
+void revocable_withdraw_access(struct revocable_handle *rh)
+	__releases_shared(&rh->rev->srcu)
+{
+	struct revocable *rev = rh->rev;
+
+	srcu_read_unlock(&rev->srcu, rh->idx);
+}
+EXPORT_SYMBOL_GPL(revocable_withdraw_access);
diff --git a/include/linux/revocable.h b/include/linux/revocable.h
new file mode 100644
index 000000000000..bd432955a9c5
--- /dev/null
+++ b/include/linux/revocable.h
@@ -0,0 +1,222 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright 2026 Google LLC
+ */
+
+#ifndef __LINUX_REVOCABLE_H
+#define __LINUX_REVOCABLE_H
+
+#include <linux/kref.h>
+#include <linux/srcu.h>
+#include <linux/workqueue.h>
+
+/**
+ * struct revocable - A handle for resource provider.
+ * @srcu: The SRCU to protect the resource.
+ * @res:  The pointer of resource.  It can point to anything.
+ * @kref: The refcount for this handle.
+ * @dynamic: Indicate if the handle is dynamically allocated.
+ * @release_work: Work item for deferred cleanup in process context.
+ *
+ * Note: All members of this structure are intended to be opaque and should
+ * not be accessed directly by the users.
+ */
+struct revocable {
+	struct srcu_struct srcu;
+	void __rcu *res;
+	struct kref kref;
+	bool dynamic;
+	struct work_struct release_work;
+};
+
+/**
+ * struct revocable_handle - A handle for resource consumer.
+ * @rev: The pointer of resource provider.
+ * @idx: The index for the SRCU critical section.
+ * @dynamic: Indicate if @rev is dynamically allocated.
+ *
+ * Note: All members of this structure are intended to be opaque and should
+ * not be accessed directly by the users.
+ */
+struct revocable_handle {
+	struct revocable *rev;
+	int idx;
+	bool dynamic;
+};
+
+/* For embedded provider handle. */
+int revocable_init(struct revocable *rev, void *res);
+void revocable_destroy(struct revocable *rev);
+
+/* For dynamically allocated provider handle. */
+struct revocable *revocable_alloc(void *res);
+void revocable_get(struct revocable *rev);
+void revocable_put(struct revocable *rev);
+
+void revocable_revoke(struct revocable *rev);
+
+void revocable_handle_init(struct revocable *rev, struct revocable_handle *rh);
+void revocable_handle_destroy(struct revocable_handle *rh);
+void *revocable_try_access(struct revocable_handle *rh)
+	__acquires_shared(&rh->rev->srcu);
+void revocable_withdraw_access(struct revocable_handle *rh)
+	__releases_shared(&rh->rev->srcu);
+
+static __always_inline void __revocable_cleanup(struct revocable_handle **rh)
+	__releases_shared(&(*rh)->rev->srcu)
+{
+	revocable_withdraw_access(*rh);
+	revocable_handle_destroy(*rh);
+}
+
+#define _revocable_try_access_with(_rev, _rh, _res)				\
+	struct revocable_handle _rh;						\
+	struct revocable_handle *__UNIQUE_ID(name)				\
+		__cleanup(__revocable_cleanup) = &_rh;				\
+										\
+	revocable_handle_init(_rev, &_rh);					\
+	_res = revocable_try_access(&_rh)
+
+/**
+ * revocable_try_access_with() - A helper for accessing revocable resource
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * The macro simplifies the access-release cycle for consumers, ensuring that
+ * corresponding revocable_withdraw_access() and revocable_handle_destroy() are
+ * called, even in the case of an early exit.
+ *
+ * It creates a local variable in the current scope.  @_res is populated with
+ * the result of revocable_try_access().  Callers **must** check if @_res is
+ * ``NULL`` before using it.  The revocable_withdraw_access() function is
+ * automatically called when the scope is exited.
+ *
+ * Note: It shares the same issue with guard() in cleanup.h.  No goto statements
+ * are allowed before the helper.  Otherwise, the compiler fails with
+ * "jump bypasses initialization of variable with __attribute__((cleanup))".
+ */
+#define revocable_try_access_with(_rev, _res)					\
+	_revocable_try_access_with(_rev, __UNIQUE_ID(name), _res)
+
+/**
+ * revocable_try_access_or_return_err() - Variant of revocable_try_access_with()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ * @_err: The error code to return if resource is revoked.
+ *
+ * Similar to revocable_try_access_with() but returns from the current function
+ * with @_err if the resource is revoked.  Callers don't need to check @_res for
+ * ``NULL`` as this handles the revocation case by returning early.
+ */
+#define revocable_try_access_or_return_err(_rev, _res, _err)			\
+	_revocable_try_access_with(_rev, __UNIQUE_ID(name), _res);		\
+	if (!_res)								\
+		return _err
+
+/**
+ * revocable_try_access_or_return() - Variant of revocable_try_access_with()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * Similar to revocable_try_access_or_return_err() but returns -ENODEV if the
+ * resource is revoked.
+ */
+#define revocable_try_access_or_return(_rev, _res)				\
+	revocable_try_access_or_return_err(_rev, _res, -ENODEV)
+
+/**
+ * revocable_try_access_or_return_void() - Variant of revocable_try_access_with()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * Similar to revocable_try_access_or_return_err() but returns void if the
+ * resource is revoked.
+ */
+#define revocable_try_access_or_return_void(_rev, _res)				\
+	_revocable_try_access_with(_rev, __UNIQUE_ID(name), _res);		\
+	if (!_res)								\
+		return
+
+#define _revocable_try_access_with_scoped(_rev, _rh, _label, _res)		\
+	for (struct revocable_handle _rh,					\
+		*__UNIQUE_ID(name) __cleanup(__revocable_cleanup) = &_rh;	\
+	     ({ revocable_handle_init(_rev, &_rh);				\
+		_res = revocable_try_access(&_rh);				\
+		true; });							\
+	     ({ goto _label; }))						\
+		if (0) {							\
+_label:										\
+			break;							\
+		} else
+
+/**
+ * revocable_try_access_with_scoped() - Variant of revocable_try_access_with()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * Similar to revocable_try_access_with() but with an explicit scope from a
+ * temporary ``for`` loop.
+ */
+#define revocable_try_access_with_scoped(_rev, _res)				\
+	_revocable_try_access_with_scoped(_rev, __UNIQUE_ID(name),		\
+					  __UNIQUE_ID(label), _res)
+
+/**
+ * revocable_try_access_or_return_err_scoped() - Variant of revocable_try_access_with_scoped()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ * @_err: The error code to return if resource is revoked.
+ *
+ * Similar to revocable_try_access_with_scoped() but returns from the current
+ * function with @_err if the resource is revoked.  Callers don't need to check
+ * @_res for ``NULL`` as this handles the revocation case by returning early.
+ */
+#define revocable_try_access_or_return_err_scoped(_rev, _res, _err)		\
+	_revocable_try_access_with_scoped(_rev, __UNIQUE_ID(name),		\
+					  __UNIQUE_ID(label), _res)		\
+	if (!_res) {								\
+		return _err;							\
+	} else
+
+/**
+ * revocable_try_access_or_return_scoped() - Variant of revocable_try_access_with_scoped()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * Similar to revocable_try_access_or_return_err_scoped() but returns -ENODEV
+ * if the resource is revoked.
+ */
+#define revocable_try_access_or_return_scoped(_rev, _res)			\
+	revocable_try_access_or_return_err_scoped(_rev, _res, -ENODEV)
+
+/**
+ * revocable_try_access_or_return_void_scoped() - Variant of revocable_try_access_with_scoped()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * Similar to revocable_try_access_or_return_err_scoped() but returns void
+ * if the resource is revoked.
+ */
+#define revocable_try_access_or_return_void_scoped(_rev, _res)			\
+	_revocable_try_access_with_scoped(_rev, __UNIQUE_ID(name),		\
+					  __UNIQUE_ID(label), _res)		\
+	if (!_res) {								\
+		return;								\
+	} else
+
+/**
+ * revocable_try_access_or_skip_scoped() - Variant of revocable_try_access_with_scoped()
+ * @_rev: The pointer of resource provider.
+ * @_res: A pointer variable that will be assigned the resource.
+ *
+ * Similar to revocable_try_access_with_scoped() but skips the following code
+ * block if the resource is revoked.
+ */
+#define revocable_try_access_or_skip_scoped(_rev, _res)				\
+	_revocable_try_access_with_scoped(_rev, __UNIQUE_ID(name),		\
+					  __UNIQUE_ID(label), _res)		\
+	if (!_res) {								\
+		break;								\
+	} else
+
+#endif /* __LINUX_REVOCABLE_H */
-- 
2.53.0

