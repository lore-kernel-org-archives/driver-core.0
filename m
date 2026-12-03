Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326896;
	b=HgCfS3CpLlWgAacvaUtMOdBCxf9puHVVTuhxytzHFcf3hqYcDUf8FqIWPh0Cib3A1uJ5
	 RAUdsYHSmxVvevPdhAP+o1//6T9ljl4Kg/q3ZTzewTu9EdCUGHdbArpjYCClyWSdp367i
	 bkeMO/NLCQ+bhg1FJzrghqmznkAY8WsJUQ01F0dw5CRr6bJp7edAS9LMfYATUlFibgNgz
	 KkYLZM3c8G9nLToEaaAtmwQFZIObfPYHzCDC5FhoOv36LmatqIs8ISxbIV13TUiLLkcRw
	 Fd+DjbAg0ZDVjNMyU/Sc5G5tDwvrxImMGxERFwKz5Z/7JAI7/PHHdT8LRTXeI5Ic73g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4Xdbi9mikevSbNiu6DOBXq9bBzfHGWXDjr1coGFFvk=;
	b=QmlJb6aHWGE5R5ZlyMp/eCXv1MI545Y5+7zBDT6/RyFP6i+XnX3mcq77+W9cMAlUGPC8
	 2LMbw1NVuwxDZgvZriYrg6xPEmDJlA3Dn3ua71iSMFbt89AsUBT0FX8ZrJAIlhvWquiLu
	 wNJlltDeys1nCY5vciLVMGMAQ9PUfbvgl2AcLOHrbeEIyFblk39e1CxggsNyBpbymRpSE
	 w88ElknqdajFmch1e6xUOkSkcOpqIPJncKhHQM2KcMMLh5ajDkxAeHMT3sR0b9wpcs4HG
	 e8J/xTqjlJ0v+6ETovPzr6+52d52rhC8wqaIeGp+upRzJDby23lomDY2w2k7XmO+EMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aq3V4Eny;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722260A3825
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 19:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4722260A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aq3V4Eny
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso253285c88.1
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326895; x=1796931695; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4Xdbi9mikevSbNiu6DOBXq9bBzfHGWXDjr1coGFFvk=;
        b=aq3V4EnyAQRzMTiVF1czOSANu+VYMuIqzAfyQv2a9XxdXiNDd/QJwyKcz8Exxu9ccZ
         1Sc0NXM1PF9W1oOIVJXf63Bl6dPgDr0BdJmDguaGRaDCEZRetXtu12vO8BjjhU3oTWQP
         2P6VqsDd5OB3aT61BGDIEuE9bL173u7TKcsrI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326895; x=1796931695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4Xdbi9mikevSbNiu6DOBXq9bBzfHGWXDjr1coGFFvk=;
        b=VEmgWgWFJxrLKThpw3ttqSdmgba9n4L7A63nrKTZ+p0FvC4/+s+i/Ipsu4PAIgGugt
         ALy3Oj1AFbSh5+1gYt/qK/pLJkIwVrbqy6fvy4ZLsyRK3xu31U93Pn9lQUF8akFaZwPC
         okhpPWsA987FxJIQSqxDpQk10id047tepR2cASMtSv8L7Bvnjn3aDG9QNKqA9fJTRAlB
         FMNc1k8yek43oqe2dE1YFLOOj3k9xDHIsgu1e/2/j66ZcAs7QBHnp5Joho70LqIPiCuW
         RPlEOF5Z0BQJT7zOT4F4GMrHOZ4QSiUsXqDrJbRlE9kRVvOKHL/IqyYSewX0VQUSdSFq
         1DrA==
X-Forwarded-Encrypted: i=1; AL+hErGbQFeQ/MdAgQLA1Rso+mnhJs/5JEJm/6F4LH6vnFUYVYVRX+16AvQsh7z4DDWD4hZuClQw1EFcaGqDXg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9fS0ZXdJ9gR/EF1WDg//aDLfp8yh5+3wkG51gQwi3nO2gAYd/e
	dEbCe0dGFj8AdqtTVjw4GFYgh1+/JhjMmBJNWFbfbaWtyIMwCU79DtEQhI8A2M2wOQ==
X-Gm-Gg: AZFdTZeSo2CBCbl9KIRjHCr99a6Lwt2801DWF6tfsW6yOiPQm6uW5WhIXViFYWl5Woq
	+gc4teiHigiTu+/ORvkC6/vwGoEJ3NpRY7OFcyJe54ZqSjphCT4vswO3kbV5h/zQ8Ubx4Yfd6mL
	y1BkRMFWyeponEg1s31ubpZi0eB6gYm6c/dCgIG6eh7SFeqCW4IVZl1Q054SfIhlCUzGU1an5lm
	3ILRTj6bZ49MnKAltUa7KMs6t3Ly4z7OGHuWL8VQYcnpekedbfgMtVJ6np3ZQfRSxT8ZlyIYUHK
	DbwZf2ARMt3anMnkzi2nMjHAmMy0NCY1WHlZLXk1EfQXHiEHJIcJzpQW4zjRvrQdjTtDGBv8EdW
	XUFsm10R4YQC72xZ3SOGPF6BdJRH47u2Sg/ztejk9HTGEZnhfXe7+Yg44NqbwbGlDGzC7+1vaEI
	8G27k+Cd1np5+M+E9s2mbZrzEGKoTklHcqDqZudOqDxhgGkyVfWAkbO+Pox7t8Odk9WAu76YyfO
	Z+neE8+6/4PWswt7mxCMsZfmcYF8JaMoNNU1P74z+skG8Nff+LCDa/Kr0vfVB5Vr6gJ/TRHrr6t
	TOEIi/d4TXz6MLohC8MOI6p7L+veDHl7sDsS6UvB7jHEJaB0Zlm6Kvkm7fKn7cA7FACkYJiEA75
	Mp3JpvL4526X0
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr41530806eec.38.1796326895196;
        Thu, 03 Dec 2026 11:41:35 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38707b612cbsm81202124eec.4.2026.12.03.11.41.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:34 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 1/5] PM: runtime: Drop excess last_busy update from docs
Date: Thu,  3 Dec 2026 11:41:02 -0800
Message-ID: <20261203114105.1.Ib8882402e2091df5a6c7206c844ab1d74cb594ae@changeid>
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

rpm_resume() already updates last_busy on all successful resumes, so
there's no point in a .runtime_resume() callback repeating it.

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/runtime_pm.rst | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index ad700b63fecf..569456591071 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -704,7 +704,6 @@ Here is a schematic pseudo-code example:
 		lock(&foo->private_lock);
 		/* ... resume the device ... */
 		foo->is_suspended = 0;
-		pm_runtime_mark_last_busy(&foo->dev);
 		if (foo->num_pending_requests > 0)
 			foo_process_next_request(foo);
 		unlock(&foo->private_lock);
-- 
2.56.1.915.g69d5ec7298-goog

