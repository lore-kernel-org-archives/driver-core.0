Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326899;
	b=EdMz6xL5rlYo5W+Jkhi1JvRLZngONRGQb70yLj5S5oEFe/aaNXD+A/0B/M8QmyQCDAa9
	 VCa5ZfzeNfDesWrgNrBSYPSUd7L4uB2DbYYgS1RZs0zQIbUO0dao8e0HG8f5AfSxLfwBS
	 Ovlt4kJpBX4qfvSRhzXqimNvDPN13x5h9qUjULicvvG7KfrcgDEg6muluV4HrgHdL6y+f
	 PYiUX4nOcFldl5LIWkyItx8gOQQ+qbWql2m2H8xH+g7FPa44A3Xnrwt7xv3G5jwu61gz2
	 5f3ecej+apXTD00JFuRoXaAOBeLA2huH4s0gnYMnfOIQMiu9rxd7DcEoZQOp0Gqn7zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uhmYfhcvTJWrGsjOcpEmrcElosc2+DV20KLWHl+nIzg=;
	b=RJoJtS5xielpBbc3MywC3Uo/h1tpWbi3Wyj1mKBB/EZIUXcRSuj4n+s5Ozkt5YnCzDbT
	 iWGGbYszBg7co856bHvvjXB872TV4nLVDSta7zBY2rXOBWZNHr4rkdKktXqmf3mc/pOrG
	 vWwBAyjkT+SXPojIGaRAvVRoEt2+YxYOxHDc3ufjw5Hy8jmTbx2ufu8XeHYbYTSjaNykn
	 jOFTcQ8ULdps3ET7f+0oXpA5TvF/ONufJgFLiaURddkopkie4rwqKLU9uk8Nc+M2W9i7Q
	 AOqam96T4p8lnFOBgAoZnd86tirUlxvdkjMF0i43ZBaHduxwkRGeR4M1uK3PGG93WfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MAkBUF9M;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D0E60A3808
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 19:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D0E60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MAkBUF9M
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso399165c88.0
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326897; x=1796931697; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhmYfhcvTJWrGsjOcpEmrcElosc2+DV20KLWHl+nIzg=;
        b=MAkBUF9Mjevuxt69dyXgXxTXoMIjrOMRFdxSerc19/ksu+r730zgNosDnPn675Xk7W
         dHQCxq0ksvsxXqNnbgrh6im6ZNNj9xSYtJ6VMb+u3l7itBSXH2l2nHFlbjI/jz4QmD5Y
         nVtvcWuxwf25m8YTfmZvqCEiu+oh9h6GsW//Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326897; x=1796931697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhmYfhcvTJWrGsjOcpEmrcElosc2+DV20KLWHl+nIzg=;
        b=bTxftE53oLIoS3AbdUmJVUBPtr5hn1P7W+8bhIp/CxtmpqcieBC+jeflWEK23jPrmt
         vq8U3LbFOeV/IKxbuLCcUKTwzvgh9xCrqksHaJtr9HlqD+/ocu7AnedUb5gMttQ2JIJo
         imJP+vUioh4UD7yPpr9LgUUH0+HjUArQBX3jFJ7ehgnw5GW2Ad2NiJDy1WH6zyU3mnG2
         HN/F/kGvSf+/0tHbRCyK5tXugwRnYwlBG9CX/iHUw9Yi0RkUH2PHl3fnoyJJ10R/hKWU
         sUpz+/RvalJOPKnGKoBF+opXkAlVNkLoGRMuUE31Nc0ANLpJTcw8UEULf8k+qmt3tQr9
         CAOA==
X-Forwarded-Encrypted: i=1; AL+hErEVeZl9t74RBrIGcKphuvQWcr1SsPhUKRyG8oH5+M73t3Sa2vfhHVGo4K1hd1+aZ79qOLGvAl5922VehA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8emHRGhpR9QgIjwoXEImriRCnURdovXoIxAADUSEAPaN3NeqWU
	Jgmrg8dQ+8R4iNk2N9UVaDNidfX6XUM7W8OVNkRCvJ0FP5uIPqc6Vv/Zd4602uoYpQ==
X-Gm-Gg: AZFdTZeCZvHKGu0UnlQ0czQuqsHhV0R6gDK2cU8QJULMLrYmQtf2OFRu4P+KWEHNea/
	7NCEqZAZDy/X9w1i2ceL/EjSHMHLv9EBJGyET7POrQVXgVOJfJ4EksuO3lFHChIOUjA/kHvyR5p
	JQNxbSk1dAnKm9GEesHQ+qPmtF6yHNedhCtw8/i3NbYugYmDerW+sN53RJfuRKpC8rkvLFjahDb
	dKowv1oFOy/D8MeYzR8TO3qIKixTJp+pZTUrTlfFzuXjjNS1qNptyeVkK8VBSwUZB8zKF/nYzES
	21wslmNAtV+UFvxWbkr3mwOItMahJBPxl32zobEJBC31dHI7+Qd0a8qs0WUgqyzwyzzDtN1MMx+
	6MSF2ClxNFWBogZ8gTKxpYNcHhCmmywgLXWoX4/7dzJIk9QgRY/xaAx+wtLIg7WGwrL/h3RgtUc
	ISfMKVLnuV+8oY/zeJLKfGjSRflRILLokWq0728UZYn/U5LoQUUVAsFOI5dX1sjP7umCAWZA+lz
	5YDSGYJbhXV5pwfmjuCaTTvjPmKqwvcHyo171XNf+nEyFDA1tRSuyx8niYX3GcUvTAXR0q9zbPe
	EkOW3CG2y0pKlpGwhQXY5I4slGUiqMnzuUOu2Vt7HYdFkOwuEH/SZsHEWEqOhYwZlDM=
X-Received: by 2002:a05:701b:2719:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5a525b322mr17146943c88.36.1796326897345;
        Thu, 03 Dec 2026 11:41:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b5d6455949sm236888c88.9.2026.12.03.11.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:36 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 2/5] PM: runtime: Document automatic last_busy updates for idle/put helpers
Date: Thu,  3 Dec 2026 11:41:03 -0800
Message-ID: <20261203114105.2.I784485714a0b997df1c2f7bc62008d17be89126c@changeid>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203194116.2654103-1-briannorris@chromium.org>
References: <20261203194116.2654103-1-briannorris@chromium.org>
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

Now that rpm_idle() and __pm_runtime_idle() automatically update
power.last_busy before suspending or dropping the usage count [1],
update the kernel-doc comments for pm_runtime_idle(), pm_request_idle(),
and pm_runtime_put() to reflect this.

Also clarify in pm_runtime_autosuspend() that it respects the
autosuspend delay unlike pm_runtime_suspend(), since this remains as a
rare case where *_autosuspend() suffixes represent important
differences.

Factor these updates into Documentation/power/runtime_pm.rst, where
there are fewer cases where pm_runtime_mark_last_busy() is needed.

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting autosuspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() paths")

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/runtime_pm.rst | 11 +++--------
 include/linux/pm_runtime.h         | 21 ++++++++++++---------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index 569456591071..d29d45b437b4 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -405,8 +405,9 @@ probe. This can happen with systems such as the network device layer.
 It may be desirable to suspend the device once ->probe() has finished.
 Therefore the driver core uses the asynchronous pm_request_idle() to submit a
 request to execute the subsystem-level idle callback for the device at that
-time.  A driver that makes use of the runtime autosuspend feature may want to
-update the last busy mark before returning from ->probe().
+time.  Because pm_request_idle() updates the last busy mark automatically,
+drivers using autosuspend do not need to update it before returning from
+->probe().
 
 Moreover, the driver core prevents runtime PM callbacks from racing with the bus
 notifier callback in __device_release_driver(), which is necessary because the
@@ -1096,12 +1097,6 @@ accordingly.
 		pm_runtime_set_autosuspend_delay(dev, 2000);
 		pm_runtime_use_autosuspend(dev);
 
-		/*
-		 * Update last busy timestamp so the driver core's post-probe
-		 * pm_request_idle() respects the autosuspend delay.
-		 */
-		pm_runtime_mark_last_busy(dev);
-
 		/*
 		 * devm_pm_runtime_enable() ensures that pm_runtime_disable()
 		 * and pm_runtime_dont_use_autosuspend() are called upon driver
diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index db28b46bd0cb..7e27700aef21 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -355,9 +355,8 @@ static inline int pm_runtime_force_resume(struct device *dev) { return -ENXIO; }
  * pm_runtime_idle - Conditionally initiate autosuspend of a device or suspend it.
  * @dev: Target device.
  *
- * Invoke the "idle check" callback of @dev and, depending on its return value,
- * initiate autosuspend of @dev or suspend it (depending on whether or not
- * autosuspend has been enabled for it).
+ * Update the last access time of @dev, invoke its "idle check" callback, and
+ * if successful, initiate autosuspend of @dev (if enabled) or suspend it.
  *
  * Return:
  * * %0: Success.
@@ -406,7 +405,8 @@ static inline int pm_runtime_suspend(struct device *dev)
  *
  * First update the last access time, then initiate autosuspend of @dev or
  * suspend it (depending on whether or not autosuspend is enabled for it)
- * without engaging its "idle check" callback.
+ * without engaging its "idle check" callback. Unlike pm_runtime_suspend(),
+ * this respects any configured autosuspend delay.
  *
  * Return:
  * * %1: Success; device was already suspended.
@@ -445,8 +445,10 @@ static inline int pm_runtime_resume(struct device *dev)
  * pm_request_idle - Request an asynchronous idle check for a device.
  * @dev: Target device.
  *
- * Asynchronously request the PM core to evaluate whether @dev can be idled
- * or suspended, invoking its ->runtime_idle() callback if provided.
+ * Update the last access time of @dev and asynchronously request the PM core
+ * to evaluate whether @dev can be idled or suspended, invoking its
+ * ->runtime_idle() callback if provided (and respecting any configured
+ * autosuspend delay if autosuspend is enabled).
  *
  * Return:
  * * %0: Success.
@@ -578,9 +580,10 @@ static inline int pm_runtime_resume_and_get(struct device *dev)
  * pm_runtime_put - Drop device usage counter and request asynchronous idle check.
  * @dev: Target device.
  *
- * Decrement the runtime PM usage counter of @dev. If the counter reaches zero
- * and the device has no active child dependencies, asynchronously request the
- * PM core to idle or suspend the device.
+ * Update the last access time of @dev and decrement its runtime PM usage
+ * counter. If the counter reaches zero and the device has no active child
+ * dependencies, asynchronously request the PM core to idle or suspend the
+ * device (respecting its autosuspend delay if autosuspend is enabled).
  */
 static inline void pm_runtime_put(struct device *dev)
 {
-- 
2.56.1.915.g69d5ec7298-goog

