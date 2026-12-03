Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326900;
	b=Nhl1Mzw1o9koSxQiSS/RpOAyd6bjwrwgYutFhgh9P8yUGXG9Piw+I7abKL9ws1hM0PLT
	 d2Yobkrcs/yRY2x2s65ktxU5Hn+enePTvZ4bcK4zsfTMxOj9mci3JRhv0vbdCA5WbDKB/
	 gnZpQx7gvKMXAkUU1ZzAdQBOh6sNVesnYp4U7xCS2icdZdHqMy33tg3NnjTtLDTvYTqRT
	 2V+dj7JzPFZtAmS2vFlGPymizSAjWnK7hPdPZeW2RfVB4HNxJRT8rnANEEjRKD/y1oCTR
	 d1msi/sLM8MqxJ/X8nA/RKAqhyBnoSV3/9NQfaQfixCkjvJfbgOK/USZG0CvzRk9kUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dsbUHxM67o03xJoL6Zz53eb2nHaRq3ADYGNGiTgHncs=;
	b=BfTfoa5iLbtX1kgW/05TijIN1tq8ZUsfYI9Kf07H5wvnWO0SQUYLWAsxQBfcaSnYsiYz
	 EDvSGlGUki6uqDP5EVOvXphh963jpXf3gq5ISI4RiMwlLIrQYka9tOLRv/D+fQ76aDuu1
	 emt2C7ZlC/zRIHrAzuB93/DwxlTnks4GiyrBu+jiXzWD6SnnYIHuHxkrch2BsRtP2v2mT
	 PwLBI9xwT171aV4tk3X95pIB/HKCA0siGL172oECaU3DQ8U33dzkeyVSu2tWpbQ42nw7H
	 OCH25E2sWOJ9IyzoF1O4HlqYnifCnFJGrWSRM6toiEz2FsteFEW6hiQjwopuP6tzIfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P+qXCGjP;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF4A60A3808
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 19:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF4A60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P+qXCGjP
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so190296c88.0
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326899; x=1796931699; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsbUHxM67o03xJoL6Zz53eb2nHaRq3ADYGNGiTgHncs=;
        b=P+qXCGjPiDmlUsHrTnNcGntxbM9rLV5nVAdqd8755D9vTm36KfW9ZT0g+0T1elUNa9
         HE1V7SIGeO3X/HxvBTtPaP1L3NML5VSotEITX77vGh/ZAEl2sjccNMZdwux9PwtfHMH0
         NIFoHvpQaLg80z1d/k7IXzjlcvXz4R37Z3dYg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326899; x=1796931699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsbUHxM67o03xJoL6Zz53eb2nHaRq3ADYGNGiTgHncs=;
        b=AicblLNqN+MByO6BXyGyMy44+Kg5q6rIbxwOjItweWJeSHIEoPsKw2VVoVmbmTuWOV
         Wux0B5nv93WoqSqG1ys+wjUE+EN9nwzirEd2hNs+XMMNAX8oe1CGITP2km0R9gQ5k8eT
         A41YN2vUj8koFrauc5yTQCCPc8I1Fy4knQvUvF76TODAavpN8Ue4oCtCYDlOk3E9VXHx
         E6ToEwYW49NOv1IscqnihkCViRF9PQiu+L8Zilzl3NBdPrP40m0gnqItKF9DhPMlqnBd
         t1QTTpvUmx68GTIP2+TuXC82QB2imtBvqJkW8seLej9WFNVM5FTd5f3eoVKR+bF5g3kf
         2D1w==
X-Forwarded-Encrypted: i=1; AL+hErHw7Y7zoZvCNmCi2iwBrmSJf8qam7/nQslQxCJ4iaSJ5tEi7pQr2HalNxhzQs88soxx4O0kGsX7vrn3FQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xkvFEll29VVhTD5enufwHj28a6+rFG935mGgKepIUmY+iVp3h
	x/5atx9v7yhgHdmNBnWCH1Brent5QKrQLHcQ1fO7Vp2Nlak+XI4u85BD+IrIZfbZoiFxmCGH/kw
	Lavc=
X-Gm-Gg: AZFdTZcqGi8E6fVg98ktBUvBWue2mAuRQqU6QsiE+Vtjyu+jCnmi5UzfwGMdQb07B+q
	l5r/aVV2zO4oR9HEBItQML++eSWRi1RIB0zPWnxCt9s3tqAUcaTBNsgnz2M15DYpeBlrIzE7Pcj
	vA3/T10Jr2Vo/N8S6oZmrw2KlxsAi/8+uPJPwChRJBozxYoAievuOf4GbDnT4UaTJo/61OP+AW5
	+r+2tPtyWJ2Fxt+7sOpOCk/ryi5oMIk8NfI9fcqqV2GbCNWCmC4bURuh2Qo0QZxHsSWmcjGtbFV
	eigwFWv2/LxPC86rmYMeO0Bk1x29GleJfD7bx1jh1Q3A+hDAFxEpSZxQnmUmgC7PKoGp1QxyNpu
	wqRSrRaY+zvkBz3nIFwzzU7WM1CiwkkoSfXckJPEWXyVxwcpvox7Epxs4wwj2bv1WhFJDFnK1+O
	lfE5ko8+6PN2mXkEpdKm9OgD+KztAj8t1Qq4iVQX4DOemlUGov80ELgsQcd2vZragrP8vxfsl4F
	A0n6/Wxvvh7rgrjKLqoKZj6YiS9Sr0k+VzeITkmDmztLCgk+satHSzzeCF4elroV7N5jws0jgMX
	4XUHE+9coKAGfOwGUcOlqzVTCoVptQU+EIvvh8SbaL1u9YjwmMInnH1InE4JEwAIyFg=
X-Received: by 2002:a05:701a:cccd:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b55692aa4emr42535234c88.36.1796326899117;
        Thu, 03 Dec 2026 11:41:39 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b5d64706d3sm226146c88.13.2026.12.03.11.41.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:38 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 3/5] PM: runtime: Deprecate *_autosuspend() put and guard helpers in pm_runtime.h
Date: Thu,  3 Dec 2026 11:41:04 -0800
Message-ID: <20261203114105.3.I612b0b90d56da7c77168d567529bace7612a41c7@changeid>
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

Now that rpm_idle() and __pm_runtime_idle() update power.last_busy
before suspending or dropping the usage count [1], pm_runtime_put(),
pm_runtime_put_sync(), and the PM_RUNTIME_ACQUIRE*() macros
automatically update power.last_busy and respect any configured
autosuspend delay.

This makes pm_runtime_put_autosuspend(),
pm_runtime_put_sync_autosuspend(), and the
PM_RUNTIME_ACQUIRE*_AUTOSUSPEND() variants largely redundant with their
no-suffix counterparts, differing mainly in that they bypass
->runtime_idle() and that pm_runtime_put() returns void rather than int.

Separately, I'm working on removing their remaining differences [2][3].

Regardless, at this point, the differences are hardly noticeable, and
therefore it makes little sense to have runtime PM users make a choice
between them -- we should simply recommend the simpler-named choice
(e.g., pm_runtime_put(), rather than pm_runtime_put_autosuspend()), and
prepare to remove the suffixed versions.

Update the comments in include/linux/pm_runtime.h to reflect these
recommendations and reduce mentions of the deprecated *_autosuspend()
variants.

For kerneldoc, I turn the deprecated functions into non-kerneldoc (/*
instead of /**), so we can stop bothering with the full documentation
format, and they stop appearing in the rendered HTML.

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting autosuspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() paths")

[2] .runtime_idle() should go away eventually, per discussions here and
    elsewhere:

    https://lore.kernel.org/all/avXs826ikSctpUnA@google.com/

[3] Much of this series has landed:

    [PATCH 00/13] PM: runtime: Convert pm_runtime_put_autosuspend() and friends to a void function
    https://lore.kernel.org/all/20261006231900.3230373-1-briannorris@chromium.org/

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 include/linux/pm_runtime.h | 83 +++++++++++++++-----------------------
 1 file changed, 32 insertions(+), 51 deletions(-)

diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index 7e27700aef21..abf148bd9841 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -584,32 +584,18 @@ static inline int pm_runtime_resume_and_get(struct device *dev)
  * counter. If the counter reaches zero and the device has no active child
  * dependencies, asynchronously request the PM core to idle or suspend the
  * device (respecting its autosuspend delay if autosuspend is enabled).
+ *
+ * This handles both autosuspend and non-autosuspend devices and is preferred
+ * over pm_runtime_put_autosuspend() for new code.
  */
 static inline void pm_runtime_put(struct device *dev)
 {
 	__pm_runtime_idle(dev, RPM_GET_PUT | RPM_ASYNC);
 }
 
-/**
- * pm_runtime_put_autosuspend - Update the last access time, drop usage counter
- * and request autosuspend.
- * @dev: Target device.
- *
- * Update the last access time of @dev and decrement its runtime PM usage
- * counter. If the counter drops to zero, asynchronously request the PM core to
- * suspend the device once its autosuspend delay has elapsed.
- *
- * Return:
- * * %1: Success. Usage counter dropped to zero, but device was already suspended.
- * * %0: Success.
- * * %-EINVAL: Runtime PM error.
- * * %-EACCES: Runtime PM disabled.
- * * %-EAGAIN: Runtime PM usage counter became non-zero or Runtime PM status
- *   change ongoing.
- * * %-EBUSY: Runtime PM child_count non-zero.
- * * %-EPERM: Device PM QoS resume latency 0.
- * * %-EINPROGRESS: Suspend already in progress.
- * * %-ENOSYS: %CONFIG_PM not enabled.
+/*
+ * Deprecated for new code. Prefer pm_runtime_put(), as it is functionally
+ * equivalent.
  */
 static inline int pm_runtime_put_autosuspend(struct device *dev)
 {
@@ -630,6 +616,10 @@ DEFINE_GUARD(pm_runtime_active_auto, struct device *,
  * The difference between the "_try" and "_try_enabled" variants is that the
  * former do not produce an error when runtime PM is disabled for the given
  * device.
+ *
+ * Prefer pm_runtime_active* guards over pm_runtime_active_auto*. The latter
+ * are functionally equivalent to their non-auto counterparts and will be
+ * removed eventually.
  */
 DEFINE_GUARD_COND(pm_runtime_active, _try,
 		  pm_runtime_get_active(_T, RPM_TRANSPARENT), _RET == 0)
@@ -640,7 +630,20 @@ DEFINE_GUARD_COND(pm_runtime_active_auto, _try,
 DEFINE_GUARD_COND(pm_runtime_active_auto, _try_enabled,
 		  pm_runtime_resume_and_get(_T), _RET == 0)
 
-/* ACQUIRE() wrapper macros for the guards defined above. */
+/*
+ * ACQUIRE() wrapper macros for the guards defined above.
+ *
+ * Prefer:
+ *   PM_RUNTIME_ACQUIRE()
+ *   PM_RUNTIME_ACQUIRE_IF_ENABLED()
+ *
+ * over:
+ *   PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
+ *   PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND()
+ *
+ * The AUTOSUSPEND variants are functionally equivalent to their
+ * non-AUTOSUSPEND counterparts and will be removed eventually.
+ */
 
 #define PM_RUNTIME_ACQUIRE(_dev, _var)			\
 	ACQUIRE(pm_runtime_active_try, _var)(_dev)
@@ -675,6 +678,9 @@ DEFINE_GUARD_COND(pm_runtime_active_auto, _try_enabled,
  * If @dev uses autosuspend and respecting its autosuspend delay is not
  * desirable, consider using pm_runtime_put_sync_suspend() instead.
  *
+ * pm_runtime_put_sync() handles both autosuspend and non-autosuspend devices
+ * and is preferred over pm_runtime_put_sync_autosuspend() for new code.
+ *
  * The runtime PM usage counter of @dev remains decremented in all cases, even
  * if it returns an error code.
  *
@@ -703,9 +709,8 @@ static inline int pm_runtime_put_sync(struct device *dev)
  * Decrement the runtime PM usage counter of @dev. If the counter drops to zero,
  * suspend the device synchronously.
  *
- * This API differs from pm_runtime_put_sync() and
- * pm_runtime_put_sync_autosuspend() in that it ignores any outstanding
- * autosuspend delays.
+ * This API differs from pm_runtime_put_sync() in that it ignores any
+ * outstanding autosuspend delays.
  *
  * The runtime PM usage counter of @dev remains decremented in all cases, even
  * if it returns an error code.
@@ -728,33 +733,9 @@ static inline int pm_runtime_put_sync_suspend(struct device *dev)
 	return __pm_runtime_suspend(dev, RPM_GET_PUT);
 }
 
-/**
- * pm_runtime_put_sync_autosuspend - Update the last access time of a device,
- * drop device usage counter and autosuspend if 0.
- * @dev: Target device.
- *
- * Update the last access time of @dev and decrement its runtime PM usage
- * counter. If the counter drops to zero, synchronously suspend the device (or
- * schedule autosuspend if the delay has not elapsed).
- *
- * Prefer this API over pm_runtime_put_sync() for devices that use autosuspend.
- *
- * The runtime PM usage counter of @dev remains decremented in all cases, even
- * if it returns an error code.
- *
- * Return:
- * * %1: Success. Usage counter dropped to zero, but device was already suspended.
- * * %0: Success.
- * * %-EINVAL: Runtime PM error.
- * * %-EACCES: Runtime PM disabled.
- * * %-EAGAIN: Runtime PM usage counter became non-zero or Runtime PM status
- *   change ongoing.
- * * %-EBUSY: Runtime PM child_count non-zero.
- * * %-EPERM: Device PM QoS resume latency 0.
- * * %-EINPROGRESS: Suspend already in progress.
- * * %-ENOSYS: %CONFIG_PM not enabled.
- * * Other values and conditions for the above values are possible as returned
- *   by Runtime PM suspend callbacks.
+/*
+ * Deprecated for new code. Prefer pm_runtime_put_sync(), as it is functionally
+ * equivalent.
  */
 static inline int pm_runtime_put_sync_autosuspend(struct device *dev)
 {
-- 
2.56.1.915.g69d5ec7298-goog

