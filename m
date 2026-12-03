Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261747;
	b=0p6mg00+ZPJUqOc78Run/r9VhJSqdoDZDAbVBdbM8DqhvnwKeobrcUQtzyxEsWvUxIbZ
	 C/ayQb8jjsjTmfRwuzo1LTnEFLtN9xjTfXRwesREbg/q38MK0MDokW5ud2WeAux2zXhcI
	 XDJMw2h/jPTKSrbau/yUAdbpFV6gLQ/LPjlQ3HoSMw82H/QAML0vOJSRxnxbT4BRRypSb
	 TO2KkIvC7FR2qYzmHwtXg5V/v5IrHAz7zsIW+y2lywcm2iPY7sLQ1dU0fewDhiwHcu5fs
	 70E0F5v+9TII03mJo061l7yUyIhvk1xUMJqpm2Z/6mVGLRnA/vtOphdeE4Mf/tTfhXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
	b=NgejjcloXGAvy2mVlOuVQ0t/E/Dk1NchmqiY+Rw1PW8x8/BtfJV41Z1QAn85+0qXUUNB
	 tJRvWnduqU4y8BdeAhQ4tKgaFVBHVErmUvW0yQ2vZCF0SAHEjg1VG/mhafUJtMQaRnAax
	 QtvvdXHWF1Vhod7SyNrPt7IeFUMqIncEC8/3klrCillQaROotqmchaJr82acjCR+Mh1gz
	 GFPvDIZTJu7tA5J4sy7ZRVp2F6c5HbfFNgOoRbydiTtnXCL9hatSDFaWgcovPyQU0xL6n
	 lrFhczgNGZTsVn0kdQ6G11ugMMYUhTe3BtQLMywIbPGq4ZGgcoqyqmspfUhICqjXFgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmXZmr2U;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C541606A330
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 01:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C541606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmXZmr2U
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386cf1041cdso15285462eec.0
        for <driver-core@lists.linux.dev>; Wed, 02 Dec 2026 17:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261746; x=1796866546; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
        b=xmXZmr2U+zeOVWQ835pI+VFY7APqLg/bNGNm2oAWiGTs/Lp4qCRiuHnJ0AdAQD6xdH
         GwaLmh5Ub25xCsYAtKDII/lsxCgUO14OFBDz8MSA5kPqQ6jSf/WumU7+CN5sOYmUG9n7
         MPXOCDKIFlb4MmJN3mP70aARVkJ4lDT/lB+2FGLJphFbFyeOWUcPqKxqhusNtAT+PrUp
         ZCNfR9WeAduLat5bGfLA6E0zCLvD5s/dfSF/rJdXAEcWCpRk0EYF2Pbb1ScU9DaepVWx
         u2l88dxUBHlEiHRPsN8kOasBLkTG4JuihDXY6qlyDOiRJOQYUzuGeDYDL4fcb1bu631y
         i3Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261746; x=1796866546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
        b=DDn2z7TBY4962lBVUowmGHeNbK5JzdeTP3hMR1LvDE+2mRlZNvP/gAd0OKByuTgADI
         zNW9b5sEyu3bRcWFqHWtdYkv5qn+xaKGMx7bFxO0N2bHMioLvnM352pJjcLVIT8Mj6iZ
         YweXaNGX+9DAFHmoMY9fHUXi+uKtPIhBYUCxWBH0/3F/cMFjpW97Im+NbNRIgeI9SMgJ
         EOXuqzmCvV/JHofpcm5TRFZRNLET5dl1pwPXAaRYlkbM94OgEQ3lJjm/AR28K3/RjU9f
         hXG9Xi/ku0KOS+SfEl29GPspaS3W0V0VTVNw+E2odReNY3+pYn4Xf79uxG+tuDxQY7e1
         4bzQ==
X-Forwarded-Encrypted: i=1; AL+hErFhfG3Z2Efj57aqnx1C/R835uqGfVaiFyOmqXjv9D0yvgLJsCs793MrgS7tku48vm6vmbn49JClg7EQCw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8kM2fMRoVm7CDsNUxu1/XjFSduxr7+i9g5SJsWlj+4QR1MgOJG
	Bxf24N7zYzw4Pwn5ddlYwpAfXsN1v+MPip9VVVz/2nCrca0Lpu1lq+lP
X-Gm-Gg: AZFdTZcpr/Uzt0faVDrQ6BLUpAI4RHS9Cyybdu175EVomYOC1FajqQ7j6YPZQIYubd4
	aY2NfADocF3MHMcem15BLTqQkihGDLHChlCffBMXALqcaP6PZWFkkKWbQgP+sf3yOZmINBWX1os
	NX191FNNSi81aZ0oKBCemgdDXbE0HCSLbrs2wiS9aKL5KeQfTWIHrlaecHDW10afPspB94ENGD1
	GPOzNTKy0a0HVEi3MAR5ZPxQulrhmha1BmwW5tZOIfLvYJAaXc77MHXz9p1QNiVNDOHaEo9apMC
	aj1LFXrpf/Eu7iExNRVG+nXiLmg7QnLpbh4MuNoEr7zm/G1SXFelNDI0wu6RBslhyasyc6/I4QS
	BUnP8uq2m9fNKGwNbCtzJm9N5vWT9nsCvvbN5iL7NYZwePjynwvv5qgb2fippTa+F2B+3+r+gWR
	SPZBFJRc9f2z35rKSN5x2gyhnTq3J0C+Nk4j9PNeZJLEtobrvDbMl+23rgQBsMNkNxIx7NrMvkF
	Jq0m+kIwg+tYJf7O/ao01yiID2LgTQ6ZBM8ZS9TjbM7IQZq1hIxVgd3wF9U1yRTMFnFL6ptdKp4
	b9OdLpOqLKRMVFSL7Sx2BjNj5jfCnJCNhr9J7Fsqf798gwKRsTw65DJxaNYF5jN1lQIiiggxtOa
	1672UaJJOW7XbkTrq
X-Received: by 2002:a05:693c:41c5:20b0:387:44b0:947c with SMTP id 5a478bee46e88-38744b09b1bmr220745eec.42.1796261745997;
        Wed, 02 Dec 2026 17:35:45 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:45 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:50 -0800
Subject: [PATCH 2/3] software node: replace owner pointer with managed
 bitfield
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-swnode-shared-primary-fix-v1-2-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Per-device secondary software node ownership is now tracked uniformly
with DEV_FLAG_SWNODE_ADDED, which also covers shared firmware nodes as
addressed by commit f8623ce59649 ("software node: only let the owner
release a managed node").

Replace the redundant, un-refcounted, never-cleared owner pointer in
struct swnode with a single managed bitfield packed alongside the
existing allocated flag.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/swnode.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index da36f91f6434..f9ef8f40d760 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -29,8 +29,6 @@ struct swnode {
 	struct fwnode_handle fwnode;
 	const struct software_node *node;
 	int id;
-	/* Device the managed node's lifetime is tied to. */
-	struct device *owner;
 
 	/* hierarchy */
 	struct ida child_ids;
@@ -39,6 +37,7 @@ struct swnode {
 	struct swnode *parent;
 
 	unsigned int allocated:1;
+	unsigned int managed:1;
 };
 
 static DEFINE_IDA(swnode_root_ids);
@@ -1148,7 +1147,7 @@ int device_create_managed_software_node(struct device *dev,
 	if (IS_ERR(fwnode))
 		return PTR_ERR(fwnode);
 
-	to_swnode(fwnode)->owner = dev;
+	to_swnode(fwnode)->managed = 1;
 	set_secondary_fwnode(dev, fwnode);
 	dev_set_swnode_added(dev);
 
@@ -1214,7 +1213,7 @@ void software_node_notify_remove(struct device *dev)
 	if (dev_test_and_clear_swnode_notified(dev))
 		swnode_put(swnode);
 
-	if (swnode->owner == dev && dev_test_and_clear_swnode_added(dev)) {
+	if (swnode->managed && dev_test_and_clear_swnode_added(dev)) {
 		set_secondary_fwnode(dev, NULL);
 		swnode_put(swnode);
 	}

-- 
2.56.1.915.g69d5ec7298-goog

