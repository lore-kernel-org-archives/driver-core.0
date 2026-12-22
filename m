Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983146;
	b=qYd/8IPiHRUbwUqA4keG9YYCccpPuLOdCsQZkS9LLb1RFWFcdLbzM9gTx2LpY+mUCpKS
	 Us2Y9B8zSAYUEeDU2xeYsjC8J22TmNinT9QQdMfe/q1p5RcVNNRY/r6i8iSYtdOLdb6jn
	 RWrEmve/qzxIW4N+TbpMWlCXRPncC0mOx/pzOS/wAH8s9taggLtJd3uR3TJUzZrYYuRQH
	 9IQIQU9+EI9NuBiJv7aI3w2E7dN5z+d0Ti+lgCr1KVdJuAGOF5ZWCFKBcQB1lNOzlZdFX
	 TD945z2z+spiwhiMgVbKF8PdyTu1s5o6C0trvCWcn4ZgPzkF8xQXXhF8NOSmr3zjX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7gxyM11zyVy0440k7W9kxg1b8IGDudZ7WiBi0iPjVew=;
	b=lmckcYZCfbKSE3DY+9i4Kms6kE+kNbiRbvqPmQlC0Zq5HJloY2Kr7Jq3SmVpjGiOLFxV
	 3D+30A2UWqNrDsS5jimAcOe2ByOziuxsImZL08FlfuOj008+Mhi2ETG0guy3VAYTdxsUM
	 GRTDeC6sLfVtCN1F1Ba7AkMl+dp70zhoopbUptCN1yQ1FukOJrctCVQZXcw0aYiyVHIhF
	 25c7XFek/ohhiVWDs2byLQznUbww+eORpMG4EKFPvMqmIedpGh/q1uSzZLOPHxs+uwjsU
	 eP8T4rz1mvuughu8XaWuXWA1lrAt+6hV/L9jfGYSyHLLhQEp0hfyZ/+ykCuAhy37Z/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WOtiUc5H;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A9A606A333
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 23:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A9A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WOtiUc5H
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso1568480b6e.2
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 15:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797983144; x=1798587944; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7gxyM11zyVy0440k7W9kxg1b8IGDudZ7WiBi0iPjVew=;
        b=WOtiUc5HkPJ6XbAG4PGhewzpog7y4RNTuocRHgsLZ83ISzTsHAssaVB99wUqjOXTI1
         /mTOeLRKTkYFyAMkFq2oV3KzXKn1bUYryZKgDMEQ2G8z/0wVCFY1uOSVQXEN8ZCrT8Qo
         2YTrItyr3b5q2ci4+h5I1UO/EnGmr4aJ9ie3t7WfvX6OHpNHLu13KWQJXGFAWKWwYLtF
         vsUtSRpcRO53M2oq3yKR7y7oQu/9T3M1wpQJ0gOceC+WwMb8m9IuX5dA/43sI13/W6lF
         f2CmlGiObizTN8yA6/RTI+BwkJZnb62dgQqapniT4ajj/Q2X9UTNUxMKLINkIMQgVyco
         CbKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983144; x=1798587944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gxyM11zyVy0440k7W9kxg1b8IGDudZ7WiBi0iPjVew=;
        b=MWff2u7FR5YFva7WcW5NO+wHeCOO8DDgob4SsRQPDVdnGR9TxeTlRXbybW7nCClTYn
         Yn/M1CpOEaruPtBLwN8C0FLNrxikXP1h9czZ2sDLPMG9KuTnxQHGHlXgq6xRqbBXr135
         onpYe0UTU7OzpkThXolcJCCknxkqnOCUnfZ6AHwWMNkdg6Pw5YeYVBk2Io9zzprmglSt
         lHbRU5lCv1WODykJX0DBqqv3RybVZT/xJhsFZ3egX+/yKBwy4sV4HrLTiDP0kdRTA9YT
         l/7opz6Pllq9Y/tKtsqZHDQ0E4Lv518p8o1dsN4MQx5BJq2h7aHGG1nl7gbf7JakVYza
         7SWg==
X-Forwarded-Encrypted: i=1; AL+hErEVqwNxmWU3mUKrpy98OMkyAviudld1ap6ktSxIm8V/6UeMUBn6mMar1dq85e1/c/9A4UdoVtqvOscPfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEB/7Wfl8NOn90VuJfsa/igwheldUX7GT1YgXdONycsBuu+S2JO
	mW1D83/GAXtBPj+YyBblU574O8GO8MvxfkxKC+5FCYHiTOTkWPlz/FzbdjQqdMkaepCwC3hJj2+
	jzWke76V/3y+0D0HCEs41WSs3epfNaQ==
X-Received: from jagi5-n1.prod.google.com ([2002:a05:6639:45:10b0:61b:4440:6db8])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:470b:b0:582:5eb0:324c with SMTP id 5614622812f47-589a31499b8mr3545082b6e.34.1797983143899;
 Tue, 22 Dec 2026 15:45:43 -0800 (PST)
Date: Tue, 22 Dec 2026 23:45:40 +0000
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222234542.3626363-1-zhenwenliang@google.com>
Subject: [PATCH 0/2] USB: usbmon: don't let a blocked text reader hang bus removal
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org, driver-core@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"

A read() blocked on a usbmon text file keeps debugfs_remove() from
finishing when the bus goes away, so removing the host controller hangs
(e.g. "cat /sys/kernel/debug/usb/usbmon/1u" on an idle dummy_hcd bus,
then "rmmod dummy_hcd"). Patch 2 fixes this with the debugfs cancellation
API; patch 1 adds the stubs it needs when CONFIG_DEBUG_FS=n.

Zhenwen Liang (2):
  debugfs: add stubs for the cancellation API when DEBUG_FS is disabled
  USB: usbmon: don't let a blocked text reader hang bus removal

 drivers/usb/mon/mon_text.c | 32 +++++++++++++++++++++++++++-----
 include/linux/debugfs.h    | 34 ++++++++++++++++++++++------------
 2 files changed, 49 insertions(+), 17 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

