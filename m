Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811137;
	b=b3Y1VphJrqakXP4tMe+N4bA9cEr8JCxy0WGI6mgK467aqYijHRa1fyZVjsnN1DAVviOt
	 ZZJMPtUyoSFC5Y80zLLvp/LHLRBzLLYPSAu7SjHoVqXZN+SxQaohhKQLeM/KRl/lBBVLh
	 akvB9aeABJ29MVyttD/elHAAKB6+uWm1v7valtCFZTir71ABvx9WWRGMwhK66ABxArPmW
	 fp5QQleSUfidQRJLj4ZBuZRuKrGN6MDPu7040XIwzSHWqfaxZ884IVaLgzZJPwv4PjBMm
	 Nq2DOPo7Nc5FGIUqsfQfladyBVQ4vPNgrAW0Dn+9MPC04mRLRkqBwamdXzzK84BHRtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811137;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=u7mL7muAAz8sFxuBWl7S+8jBVLtLwhF5n7jGY+rC301loIDEPvvCDVH14+FjsdgRq2oY
	 j+l5QK2k1wBXTXLhCmAQCKiffXt91EqOv22ntzhnFNy5ABDcDpTgGek2mw6XqlCPrQvWF
	 7li2P8L3Z/5ANl8A+EEhzuXN6dRFK03xjK668nXG/94IIDcPuj6FzaqGWozxGetd96o4l
	 pggEajDcbPl1sz4+FlOQlzDe9G6/hiRqIm0H9fBLzdED0dGH24xsn1EeZcxEtM26zAfNh
	 lJvVndpHvQ8JCxI5J2kYRiow8tluhaTgFuGKObqshAI8RxHP7Ahr+pxDvq19Es0A44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=eiB7aBab;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC02606A31D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 10:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=eiB7aBab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811136;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=eiB7aBabfNVCrByEksNppU9bwlajgSpLBYhOzU9McV4OZZ5TFoIrySl1HAnaSb7d
	KgUKasgSAmngBmtL01zdVOn9pL3LDrO5Y7ynHC1vGMLBGP2psS8IrPpywjZN3QKSGM8
	/qfS9b4BQr5FZ33yxRL9ZjALnWZol+Gx10yZmZQw=
From: Customer Billing <support@mslogicmx.net>
To: driver-core@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8B?=
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4a1d25-2c2a0e8b-885b-4e88-b2c3-211a27f6dbe0-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:12:16 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
