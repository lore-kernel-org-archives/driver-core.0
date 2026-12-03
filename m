Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326894;
	b=DjpJtEuA2nKMmeCvAZtb5F8VulHajj1Z63bqMRI1NT64vkOATvow49kPfbgxQ8TCJnmH
	 8BVQYgT0xfJL6tdWtFyTe8WVWlsWEYTdz8Fpm2QcLTm5khz1nN95WKGDrMjSOIeCdpxCJ
	 EPySTOqdIEstYWth4tAlszqHsWqrEhDOpWFnDsc/gQiiBDXw2nMKTtWmJNlyUt2A05eST
	 CkKbpAlntyXsIEC8UeaGAh1HuFQ8rSwp999QxHxyV7hdNqMM0VCD6+DFr7qiLeCcKBhDA
	 l2OMaH5c01s70YRzmddpJBzdIW1Y5vTMp3bW+SEMleZGd010I285Dtmx/SFs1ZaifBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PPIz1BrJNVcVSyusek1lhn6BO1MxIzl0Mr4c6DS1Z5k=;
	b=JHATsAOLNuWgA4P1lvmwoYB80y0eyixrTQbzI6kdlN/j3No9g/3r9YhvXE5Wf6ucm2Q1
	 mOhuY2F9fdGI+muNa0Px+TUdHZNHfD5j8DviIWHF9R2dVc3k5Cp8SL+7cVgalhPr92s6d
	 QUESX1aiMElKbZOkyfmB8rpOVOhZshoZYv+68AZmBfsMeIq2nF24reFnSrCcG0ZmaHswm
	 iX2wftu9q385YmCIkwoEK7CoREaxCi9F4XWF5s0wntUghdPVYg18tFsLt1SQbX3OgWKkP
	 Ym4EXYHz4v7Qa+jv48BEsb9LdjCUJIGIA59hNMa8Y6sBgP9nk7GtdDWzABNAT49hdEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LTvL+gEn;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601F560A3808
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 19:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601F560A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LTvL+gEn
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso202577c88.1
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326893; x=1796931693; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PPIz1BrJNVcVSyusek1lhn6BO1MxIzl0Mr4c6DS1Z5k=;
        b=LTvL+gEnfWNijZ2FlEEGuFga7vxJvsl8pXuj2j3F0sqBcv1UeLzZjAkrA6xp8cY+iU
         cU4alQjk4FZsxk26sXucP5qE9RmN1qF0T03FW+AKQb7Rvzmk0lrkMJ8Z5PW4NPYLQM58
         kih+g1Go6Q3AyXUwgjg1L3bKTN0pQTLU1KSxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326893; x=1796931693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PPIz1BrJNVcVSyusek1lhn6BO1MxIzl0Mr4c6DS1Z5k=;
        b=OYlwzlAgbq1hEw2B233TouAxcQKx1fqdVrJ+WE+OAeW5inXo7E0kVcTXjov1C26XEP
         Np+b6Eh9QQ4bD5Tb2U1j4lVA730SISZ7OwoXwknrXEPyD36EcqnAuUgbWAE0qJKxNqAu
         oeJOISRhg3XqgK0k8j3FDmrc2Hm1qV75oolcpmSMPt7GQ3eTphQTlZ+pDisZlAmMAlIL
         N45FvBBFoYQzTWv+OhWCQGgOIqSg+BCNdS8XePE55Ja7/pjHuj9gEsxwbNpNmpWcOos7
         sXzTWUnxd9d/nZQX5qjd+wugMFdDXFEtb4x3qX68YWNTUixqAdCPaWs4DC4Jff4Wn7PR
         XF6w==
X-Forwarded-Encrypted: i=1; AL+hErH7we4XCpfLGv4kpAgjD5RPy7r1q2zlRJCFJwXO7gD1Vs34FuUwp6eVIUVIh6zQtJ4KSBWZUmy77j5FvA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Q3ktzrx0LChWDtlkDDq/nRo8C3qeRbtKFjCBiQJxWNom+MswE
	UxUjsLIML8afUoy24ut/l70rl30AL8u24Ibd5aVa+/UtDy/1Z8UkbGAlaPyI8Ilrow==
X-Gm-Gg: AZFdTZfonBZK0DCmJ1kC+Xg/K5kbSY9Z8xY7D8KZwkQsI3rCqeYwu1AKYbf/nqtXjcs
	wdpqEVYWgp/8ujyCvq+EK1vR51EjXk8AxjCwA7VFflsZYvNZhwA1Wuy33o6wMCvj+0LK9IJCeaJ
	7Hm0fCIUtIzEHBv0PRdxfezTp/p6zL6Nbn6Ny/k3EL+HF7OArgPrDjN1Oqo5E+nuiL7M26faNTi
	4pBYD44bS7IH9wIm2Q7HIgrI2AmlW58BZLGR46IQzU3E+nmrnmyhtbFu6GSCw3Dh6DruB5xIVvF
	qSZBkAtmOwKoSjqf2FjwmdJs5FaBL4IMCpcqoV8xL7owoHjgLFKKB+UKnQF3jr/0TCCXcKIPj5N
	DmN7h1/eShdHoA2izZ0xhETfcfu8looVLSceqE8lG67jcXkMnnmGA82wTD1GllxeW5VOS9BB4Su
	18QzncqwKSqb+N4RNvY3V1KNpCeKRIhiEE7tvvBsJaFkUYQFqa8J5bWbftYyrEj6i17+LdMOO2/
	thssuWaxYY0NX+q4XcHeZ34BWTOGRt9Blk/zzaMzxZPNkEfaKfqrQuCur1qtuvKiiUusovrGGiJ
	hcKETwRS/34C1a2CT1Frf87VDWAG2xY/WXA08g9v55J1/9WEEkgGbiTLmZGYMVSlr+0=
X-Received: by 2002:a05:7022:3c0c:b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b55688bbeemr35588852c88.15.1796326893399;
        Thu, 03 Dec 2026 11:41:33 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38567ea2cc5sm117491905eec.29.2026.12.03.11.41.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:32 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 0/5] PM: runtime: Refresh last_busy docs and deprecate *_autosuspend()
Date: Thu,  3 Dec 2026 11:41:01 -0800
Message-ID: <20261203194116.2654103-1-briannorris@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

This means:

(1) several docs need updating; and
(2) there's room for simplification in recommendations.

For (2), the following are now nearly identical in functionality:

 pm_runtime_put_autosuspend()                == pm_runtime_put()
 pm_runtime_put_sync_autosuspend()           == pm_runtime_put_sync()
 PM_RUNTIME_ACQUIRE_AUTOSUSPEND()            == PM_RUNTIME_ACQUIRE()
 PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() == PM_RUNTIME_ACQUIRE_IF_ENABLED()
 pm_runtime_active_auto guard                == pm_runtime_active guard
 pm_runtime_active_auto_try guard            == pm_runtime_active_try guard
 pm_runtime_active_auto_try_enabled guard    == pm_runtime_active_try_enabled guard

The primary differences are:

 (a) the *_autosuspend() suffixes bypass .runtime_idle() [2]
 (b) pm_runtime_put() returns void rather than int [3]

There's little reason to notice those differences, and therefore it
makes little sense to have runtime PM users make a choice between them
-- we should simply recommend the simpler-named choice (e.g.,
pm_runtime_put(), rather than pm_runtime_put_autosuspend()), and prepare
to remove the suffixed versions.

This series addresses (1) by adapting the docs to the recent code
updates, and addresses (2) by deprecating the unnecessary APIs and
providing updated recommendations.

As eventual follow-up, once the recent updates settle in a release, I
figure we can:

 * turn the deprecated APIs into aliases of their replacements

 * later, choose whether to treewide replace the deprecated APIs, or
   else add soft hints to move them over time (checkpatch?)

Regards,
Brian

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting autosuspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() paths")

[2] .runtime_idle() should go away eventually, per discussions here and
    elsewhere:

    https://lore.kernel.org/all/avXs826ikSctpUnA@google.com/

    Additionally, any autosuspend-enabled driver should generally:
     - not implement .runtime_idle() at all, or
     - not notice the difference (because .runtime_suspend() should
       share similar "idle" conditions)

    If this is somehow wrong, we should notice (and fix it) in the
    process of .runtime_idle() removal.

[3] Much of this series has landed:

    [PATCH 00/13] PM: runtime: Convert pm_runtime_put_autosuspend() and friends to a void function
    https://lore.kernel.org/all/20261006231900.3230373-1-briannorris@chromium.org/


Brian Norris (5):
  PM: runtime: Drop excess last_busy update from docs
  PM: runtime: Document automatic last_busy updates for idle/put helpers
  PM: runtime: Deprecate *_autosuspend() put and guard helpers in
    pm_runtime.h
  PM: runtime: Update autosuspend helper recommendations in docs
  PM: runtime: Reduce *_autosuspend() choices in doc Examples

 Documentation/power/pci.rst        |   4 +-
 Documentation/power/runtime_pm.rst | 104 ++++++++++++-----------------
 include/linux/pm_runtime.h         | 104 ++++++++++++-----------------
 3 files changed, 89 insertions(+), 123 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

