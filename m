Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326904;
	b=y3gb2CgynooiqaRqzPFTTZn43a02xdTajo47uKd0/cIwFcg5psAIVZLHSSYolOQFB57m
	 4csdf/uL+VjaugQw3tko5oBb18KbIItw15Cn6ox9PbI3qtc7oeeR78lXBNj65voiO5jlf
	 L9xgyzTEOmnRAppG2Bq3JDzr7efwpmHkzZaSbqhyEbo0AasqRkAMH8t1Y1bEwelOGYZiu
	 JHoOyqcV0E8udqN/On5sWXiPKhdVdIuy2DCEta9fMdkiO53TALaI4sdde2HyI7g80P/H2
	 2ZEbQyay4hxO6zI4/28aRgjg96Ypw1T1C1FyStLYzNIHmLmy2EFJk4rSr+LV8xm8y9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0uZvWeySSqHMCioD8i+hU+/WRJ9z/9cpg2Lsk+xOBTM=;
	b=kJhxgh3O/RRTFKpNWqhKIdAcuU3JMdqLnLLE5xm1/AYzbLOKgIGB51CW0hhg/ZGtqcI5
	 s5iiOsc3orephdmY5TaM4D3AyiIY2sjV0/DXzrWAhodOxGjYZzpKX9WAK1ogUgrUrfI9Q
	 v4g9Yl2dbjiwRIECt2WzMB1RG/E7RnOGDMYbDIv5WLNvVrlyFsXTmYCuHN/eEoqt9Gl9q
	 fol13NJZt08lZpaq98Vh9udNKR4UZTaUs5Ru31YB59DJI5AS8Ssae7pY6VCtZDE+chm07
	 uw7rH7/xRdx4/ohynHKY24ecG/AVVU+dMEuCiKYi8J64dBWojaoxuHAzwxjkEUVS6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cdGkWTIK;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E80460A3827
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 19:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E80460A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cdGkWTIK
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so187689eec.0
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326903; x=1796931703; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uZvWeySSqHMCioD8i+hU+/WRJ9z/9cpg2Lsk+xOBTM=;
        b=cdGkWTIKjDoKi44M43R1LjaLnYoaxXY/nAdCZOZFh9wgccujnhcn1OphklYpbYcXi/
         l//KNywbKhg7gMesWhe0DAs0+5K5IFRTuKSS+EwFg30nOH+29+pj4S4WsWJDm35fz5sC
         I50k667Q0Dm+PqYyQDj4g4jXSBxUYD3YeZyEo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326903; x=1796931703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uZvWeySSqHMCioD8i+hU+/WRJ9z/9cpg2Lsk+xOBTM=;
        b=NgIAirykrzKZ8rWSKdA68NeQfNDxMmcrEn2rhpEm+/MuCdVljqr+wvDWx0XIy71Wk2
         BB5m3/RT51iiMVfPIdXrkAn5zjaSkKLWBfvXkVm+/rjOvTNyesULBgMzLLp2L7qS+U+e
         eTQxz6d3ud5dEwVNKmwQu+n56Ckfo/YOh8q8ZI5aMq3jiVT6FGwmRFFGtjJA/loZ2s98
         s/bGTS/KXl+ZrlQ5yXIH8OjncgjpN0HGBX98GPB5mh/BzcZYDACdZKhQHleyDGzrSGcy
         kQ4Vxjfj0dhlIMjX6uJisV51pM24yr0D1IRasufwL7XL8o8MEH/+By5SP9DLnpYkzM6K
         au9g==
X-Forwarded-Encrypted: i=1; AL+hErG2DHXsTGzfnAp6LCoYqarSpm2/1tcI/DWIkU0pdkmsG/i0hLWn8WowmE2MaliCf1HUdHHdpTICGdBl2Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z85S7xUJyS8cXSGspxdj1pIrqCBEFEOwV5VlaX+05l49sRZlTBK
	w+yOmbgsEc/GOv3SZiO7p7NwYZERuX1Mr7yFO8Mxh8RujHwXKTrg3OpE0fV4uxbxvw==
X-Gm-Gg: AZFdTZd3p0DzKnZRG4MPKhfSi1loH+f2GoY94q2jbb+wHrRLyflpkiUeOg0gvxAptSN
	xG5N829SqbsmhLjHePfmmGcWPQNrwihRKQCD//yRrcjxvmGUR7RNJEVun9c3zHK4Zvbm3aggZ88
	HqxJpyRPqi/i6/yF/ObLrAjp2eN2L9glH0XUcLDypxA685QHKBpULbl5HZRIGZOusp9+6sT+B0a
	b3sDuNYV6YnJh0f1dwljwe/pN5QxozGzhXdQEcZyl70xlOuns22GVvIGAWalNBHlm5pdpsGeJPR
	NwCkNNr5lXMJ9tE0hO1NHq1MPaTS7cdnYbevaOv7T7nd4ZMOzkBHkAeHASXTMdathFXrE82Uyrz
	Tde3gyFl6Tv1RoflZiZWA1OLGg3m2l3adjw+FSV1MkEJ99oBj0C/kRgeGN6A6nECgXqggrVGCxa
	gT0S6JaOR/7wQdYuAXKd4xlS27Q+Zixd6OaY/55abPhICgSpOW0CGk7/pC/7yreAin8vIDQ0CfM
	ktX/LiIgjL0OCFSbKL4BZ+uuS2VRj27W6A5cz4wdxHRElhweykcORUTyEUYzjoiz+bA2yNqpS54
	O3JgsitidoCj6kNeJYc8zvH7ESHltMUlWvGfyBhYTfciR6UGhl1IF8o0t6uaUdtheCsd3R1QS7O
	11tw42XCy7Y3L
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr31098476eec.5.1796326903095;
        Thu, 03 Dec 2026 11:41:43 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-386aaae4960sm94740299eec.18.2026.12.03.11.41.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:42 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 5/5] PM: runtime: Reduce *_autosuspend() choices in doc Examples
Date: Thu,  3 Dec 2026 11:41:06 -0800
Message-ID: <20261203114105.5.I33ca30b070ca4c376862e25838e9dc7e1d182fac@changeid>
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

Section 10 of Documentation/power/runtime_pm.rst previously split "Basic
I/O" and "Autosuspend I/O" into separate subsections solely because
autosuspend drivers used pm_runtime_put_autosuspend() instead of
pm_runtime_put().

Now that pm_runtime_put() updates power.last_busy, we're recommending
using it instead of its *_autosuspend() counterpart, and so both cases
follow the same pattern. Fold the autosuspend behavior into "Basic I/O"
and drop the redundant "Autosuspend I/O" subsection.

Similarly, simplify the interrupt handler example, as there's no need to
consider the put() vs put_autosuspend() difference.

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/runtime_pm.rst | 48 +++++++-----------------------
 1 file changed, 10 insertions(+), 38 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index 88fdb0f80a52..d676c8a361e3 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -1154,9 +1154,11 @@ ensure the device is active by calling pm_runtime_resume_and_get() or similar.
 Basic I/O
 ~~~~~~~~~
 
-For devices without autosuspend, work completion is signaled with
-pm_runtime_put(), which drops the usage counter and queues an asynchronous idle
-check once the counter reaches zero:
+Work completion is signaled with pm_runtime_put(), which updates the
+last-access timestamp, drops the usage counter, and asynchronously requests an
+idle check and suspension (respecting any configured autosuspend delay) once
+the counter reaches zero.  It works for both autosuspend and non-autosuspend
+devices:
 
 .. code-block:: c
 
@@ -1172,44 +1174,14 @@ check once the counter reaches zero:
 		ret = foo_hardware_transfer(priv, buf, count);
 
 		/*
-		 * Drop usage counter and request asynchronous idle check (and
-		 * suspend, if possible).
+		 * Update last_busy, drop usage counter, and request
+		 * asynchronous (auto)suspend if the counter reaches zero.
 		 */
 		pm_runtime_put(priv->dev);
 
 		return ret;
 	}
 
-Autosuspend I/O
-~~~~~~~~~~~~~~~
-
-For devices using autosuspend, work completion is signaled with
-pm_runtime_put_autosuspend(), which drops the usage counter and defers
-suspension until the autosuspend delay expires:
-
-.. code-block:: c
-
-	int foo_do_transfer(struct foo_priv *priv, void *buf, size_t count)
-	{
-		int ret;
-
-		ret = pm_runtime_resume_and_get(priv->dev);
-		if (ret < 0)
-			return ret;
-
-		/* Access hardware registers or perform data transfer... */
-		ret = foo_hardware_transfer(priv, buf, count);
-
-		/*
-		 * Drop the usage counter and schedule an autosuspend once
-		 * the delay expires. Note that pm_runtime_put_autosuspend()
-		 * updates the last-access timestamp automatically.
-		 */
-		pm_runtime_put_autosuspend(priv->dev);
-
-		return ret;
-	}
-
 Synchronous Completion
 ~~~~~~~~~~~~~~~~~~~~~~
 
@@ -1280,10 +1252,10 @@ using pm_runtime_get_if_in_use() or pm_runtime_get_if_active():
 
 		/*
 		 * Release the reference acquired by pm_runtime_get_if_active().
-		 * For autosuspend devices, use pm_runtime_put_autosuspend();
-		 * for non-autosuspend devices, use pm_runtime_put().
+		 * pm_runtime_put() updates last_busy and respects autosuspend
+		 * when enabled.
 		 */
-		pm_runtime_put_autosuspend(priv->dev);
+		pm_runtime_put(priv->dev);
 
 		return ret;
 	}
-- 
2.56.1.915.g69d5ec7298-goog

