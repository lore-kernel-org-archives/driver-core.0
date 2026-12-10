Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=76.223.177.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899625;
	b=gAPTdTKO52Wz4c0EW6PCjl30ubY1NbAKCQg4j6aeAkkKA2u1Ob8PVWkh+RxGcA6kBIsj
	 dan9uD1qVKJNsoA4SoJyLTiUAPjRFTZckGT2vhp/QUn7qRdn9HXgusoX24l5juuJqMoAn
	 JbDmPZJlyi/SnA+YEIKQa+AUsTCE+KM3jLatL9fkTZMAp3ez0Wem18yM4Xeo7Bx3Zt3dZ
	 HzD44VE0lTRhuPPfxIaPaqIMTw6hV7T7oKP9uweNiHOEAVRddMiyZgl7891FZ6pTLAsSC
	 5XtrtuPKIPGZ7EEwcuOj6lSwDt2V23ij0lfQi4TGyOfblYjWRSmlOMMpGWbFK6yDScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899625;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=U7HMoDnpEmH/d6Ubw4OxUtyqjxzJB411HNQBc8ZPB64=;
	b=J33h3uWWmDoCalzKRnFZT8ZfthgJPzjReC7xRTKgRf8/r6xUmwA3jWYWOOSCVJsTsMbJ
	 Kj2b2rALDzfN4hUgTu8Pej2w1AJHf6OBOeH764W61vF6pmwwsEH2oBmrwYFfs15DMaHRm
	 P5VTBuaovE/42LrXwDyvdbVwR6CIuXpJkAe5mrVySg2DlRKK5R68OuxXTQotlg4IDbt6V
	 MlG0sqY8vCPkRx+7Il7xDJ8A/B4oY3bfD9OsJCk3MCyC5nBL4UhPC1RQRnHOkeGkaMT0U
	 704cxVUG0oWS7bfrAPeGxQIh8HjN9ZYq/7lFkeFDMrxDtkv+MPpltKIt+wT6n4T4OAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailserve.com;
	spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com;
	dkim=pass header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b="Wamia/OA";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=KaiAtJc+;
	arc=none smtp.remote-ip=76.223.177.13
Received: from c177-13.smtp-out.ap-northeast-2.amazonses.com (c177-13.smtp-out.ap-northeast-2.amazonses.com [76.223.177.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7381606A31A
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 10:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7381606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailserve.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=Wamia/OA;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=KaiAtJc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796899623;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=U7HMoDnpEmH/d6Ubw4OxUtyqjxzJB411HNQBc8ZPB64=;
	b=Wamia/OAyucJQ6WNXxSo0Wk2UwiAUcnwExxar4Uu29rsW6ZhYTmO9HGnAn0qntTR
	U0eFQBt+19Z2Wv4KWpNwNRnSW1+9G6kU5IERBZbjphpDhCY8gDqhbjDufbdp5kVzJqP
	HmMld0qI6oiHsA5DG1jU/p457ryzkuIDfYnedSlVZujq8gqvoq6+Kyvrs+Ocdk282jB
	8lWmvSbC/4wfwrrRYga8c0FFfEuDvWLFRAxE3kHpnnvEGzx60aFPrzm/SCxuTbysp+V
	r9URx0ZrGE6WZ9bXgftIsLa+maWdvNUHJZ13h3XQc4Knn/R6A1dPW7LW72luIcOonaN
	uB7EhEI06Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796899623;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=U7HMoDnpEmH/d6Ubw4OxUtyqjxzJB411HNQBc8ZPB64=;
	b=KaiAtJc+nzpEZY8E/mlhkD9DUzKv6/VcLpKlLwMyHaBO1TEpClktQIbCBtOQjbta
	KVuO4NCT4SUfkXFWhVvPu0JIlCRt1xaZqeldexZ038LkxJzs2VLYKz84kxLrjRCJ72g
	pvjvVJZsDVhUAHEn8YiULFcnTiGWJok5S6paz/9Y=
From: Account Team <account@chinamailserve.com>
To: driver-core@lists.linux.dev
Subject: =?UTF-8?Q?Your_AWS_account_is_scheduled_for_suspension=E2=80=8D=E2=80=8C?=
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
Message-ID: <010c01a25f905111-cd209e2c-6edd-4e11-858b-16366e4d2a2a-000000@ap-northeast-2.amazonses.com>
Date: Thu, 10 Dec 2026 10:47:03 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.10-76.223.177.13

Hello,

We were unable to charge your AWS account for the current billing period. T=
he account is scheduled for suspension on 20 December 2026.

Sign in to your AWS console to complete the payment and keep your services =
active.

Kind regards,
Account Team

https://us-east-2-account-notice-93c5.s3.us-east-2.amazonaws.com/billing/ac=
count.html
=E2=80=8D=E2=80=8B
