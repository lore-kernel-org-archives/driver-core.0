Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230181;
	b=QQbkFGgCRFWHOU8+oWfRuletQ23q1YyMVnv/Ahd+4l8nP/bzO6wITwjbeDNsHZmT/Fea
	 x60DXhLS7tpCoQ2U7xIoSELsATv+YWazzIlqTMWcY6xIOZZ2asLnMzFQjm1xDYlG+wuYw
	 esIkOvZcM/VlVlojgmCHh+bs2lKiZ+fflqTWbhKv9pTx4AWk0touxHicHG9IX7EL5RsgM
	 gMLCxCvfMEWVZcXMY5HyOahqMSAeHts1kDQ0aRTcR5kCD+b6hQR6YP6utXUjNiz3OcvMf
	 SbtBYEbkDP6yNbdi7rBawTgfrkUeufuXIbnlvaeE4yWsHJ6STouMMK4Dzfh1BPpxF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230181;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:X-Change-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DrQvCf9GeR6HFiNUdoUnPJv2iaiTiT/ik1Ex5ZEyhls=;
	b=ewu3NcWnPEj83a/13XWPzDWg+5mkodZlB1Va4t5QbsHLc/x3kIAyzXvCGVtKcdovP4Qu
	 GF33lqZZ9FUsFH9iIE2Qt0jBOz8L5R4JX4FoqtgzD7x1J5mYSXrpXwFXWwTfGIDU20Fl2
	 4WPbAL83kEQZCV5Z6ntftnmlhXYK7mBUN/sKZ4YIhcXnB3Xv4bpwnq4fyezNZC2hdYdyh
	 pippZTuv8mUhpQBEg3Ix0d+SOYN56qKhDSqMpMPUo1+/Ywkbd2h3NgiE3fkPnkIbhhWo/
	 Du0CweXaKpAkzOKZyqdJkT9OVsIeWwKlTli6qu87yVNnHZkSytr5UizRWjARzTBu1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=fjZwM42z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mwVD00lm;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0EB606A33B
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 16:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0EB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=fjZwM42z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mwVD00lm
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id CD85913003E3
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 11:49:39 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 11:49:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796230179; x=1796233779; bh=Dr
	QvCf9GeR6HFiNUdoUnPJv2iaiTiT/ik1Ex5ZEyhls=; b=fjZwM42zWhKQE2kR0L
	KQPY7Y4nDudVZmZbnpAJYZPXaIm55wqpAxFofdgNtwvtO8x2tubuN15cqBRv5Y+f
	wgs441y9MXpwOWDHdRdnpVeYie5mLii3nmWe4skB2RnhdMgRIxkdqwSx1EfwDXMj
	/FzCVPjZsWEshr6sXq4hIM4YlMBrtR6u9aFgt+NGQzmP744QNyMLtwmC/PH+ZOoW
	qPZHkmCMxlmnvhSIfk+nzqTMo583PL/9Ktk13kpn/sLJgsVVWH3cmpRcYgxUJJTs
	6EM5kgg7SS0mDLohmOchRCzxQj6fTJn2KUNSZ6kZr9ebIr0XFgrVfLWV6XrXWEqS
	8Irg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796230179; x=1796233779; bh=DrQvCf9GeR6HFiNUdoUnPJv2iaiT
	iT/ik1Ex5ZEyhls=; b=mwVD00lmK7jNgdEWcjz9Ab/ENjjGMX+xv1E8KULvvufa
	68nLfg+YgltQrzXrNie9/RJeh+3dAshfRj4gQyfoqrBDxTh0LrvgZMTRFCL/K3dY
	mbyWOVaKDOVic9CWlQkQAx+fQP7WamKL8WUfaivHOnzBO6HDeqJabjUe5OgTXm2F
	wLkPMksnyeg17Ig/CtsejfU3ZdFSFYCESWemIomaVI7jnon5N8VuOv9vtHzIZHvW
	DPkOdEJINyKOSaXxMmdM38//GTjL63RMGTQnkUaF9Do8sxuDtfTcZ2/POiEjvope
	Zxg8J0vkS8dyMrl7VxxjJzIC54L35lj4IN1bh+wEsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796230179; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGRyaXZlci1jb3JlQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:TSeIMPqne7REYI7CHAwOMHVcm4sTRxIW7WNxMf1/s4hWyru
	jisGZXmSU5UqNLpsZkVy1eCMtIhbwZNK27Oo2Y0EJbBTjcisIMrz6g8OCFsO1kIB
	X5h1Ti3zIJm8QJUMtyETbKFMpJ56pt4aee0+QuT1iAkH/ibK4Uz3WpV0q7kmRdhB
	uWiPWOnGoe+rPDeThhmEpYNfAkEuCIwUBMU3iAFdRx21VWkDQ6SHKlgCZHYjlJZT
	4/3Qa+w1ibzgKlgqJB6N5RNCJFlssYQ9+Ibwth2dl63j7CIa84swoDh6clGysZVw
	5/vhH47A0Cs+quHHtgULFypFU0Iq44f3dCGUEtA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:M3xvpUaUpDgP/fEcuDD7Y9/L97bt5LTYJse4muZmVZQ=:iW0uugWSqT4lvh97COzuu4WBELD1dCkYqklXzrmbl3I=;
X-ME-Sender: <xms:IkwQa_lOmkYcqP6jsEFw68vVbPGYwETjdDIDrpr61z6dlfs-NOq6cA>
    <xme:IkwQa9opwknbZTVYyUm6ZX9sm-xrSQRhoWqH0nNdqh7tPYsdFetQE8BRpsglBhlCV
    pQsjYc1QdmLDRif52nAaCJJY396F-LFINwS_UqcBvd3jU8JjcPR-r6Tzg>
X-ME-Proxy-Cause: dmFkZTFsPHJuP/iWXf5AD1ukVGLJ9GLBeGZlKmZ6DUZU8wCLm/Ea+vh2IggC04fs30aKX5
    wRRfd/5gYGhHPDwu1SYnvFROHLookB0DmMxiTy6SpXMfPmRXehS+LQ5Gw5foLgoALNx0Ka
    s/e47Clkv5N+wZ5CnwL2+JwvkjLHTCNpFuaMa/UDJdgWKfbq3A/71s7IP+Ke5XhEPp3yj3
    R5z7XnB1oUNd9ugSwCY0BKkRB491VTDSD/GzoTpLkPJUYCLGaJadoG6DaCAFtaCQdM50d6
    r3PTE/Q+vwivE2h0uYtkZc1doY9xPQ89AHVtGD9cBmyibDuiM3jAX6OetjanuZq6lK4lm+
    fxCVLoyGgzF/1pwkljm61S5h20HNqDm8twSFH7cYigY+fcH6Vr8F2uo3+PtlU3SyryAUbM
    U4rwWldPwVR6ZrAmRPJipfjt5EEiZS5X0J/uW5te/AZdHC3Zs2JLqjhpmY3Jn33UbkfjM2
    eMGRyiOkTAKV7jh/JzdvAFsPvaD1XpIrFck+n2lWuZ+vvNN1pxd1iSImbNIvLwC5WRPzI8
    COBMjxTvOz1zmNg5tNTrEaa52y7WqPJOUuzOYmXObMzCJMOapgWult3CB26HjJ77YOBS0d
    GF+uDkWBhLdViB4xeZebE+8J1O7UAHWA9NXwmW0ffIYdo8b2RhqxI6v0RQfw
X-ME-Proxy: <xmx:IkwQa7JGK4n4UjfTJ7jZ92OCRvfvF8FxDx7zcA9DGHmve40OYjMRUA>
    <xmx:IkwQaxYK18-jbcIkGQSXllC8WSEFAE_BO8s7WKiawQ0UuHOAOpGO6Q>
    <xmx:IkwQa1_rKv373LKJujkiVAd7hBoYibU-iiglE6IOxUbqIiLNZCYoUg>
    <xmx:IkwQa6b_AEdbWPyiuc1XfZXL11Jo57JiWk40GhmWEVRvZvo7MOgPKQ>
    <xmx:I0wQa8j2lps2wgbf1Zi4Lb46sMwKtb97eLFyLd22gBQA1y5X7dK1VFpX>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CF00FB6006E; Wed,  2 Dec 2026 11:49:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] kernfs: fix two races in __kernfs_new_node()
Date: Wed, 02 Dec 2026 16:45:13 +0000
Message-ID: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
X-Change-ID: 20261202-b4-kernfs-new-node-cfcf607114b4
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hello,

kernfs_find_and_get_node_by_id() can find a node in the idr while
__kernfs_new_node() is still setting it up, and after its error path has
freed it.  Patch 1 sets the deactivated bias before the node goes into
the idr, and patch 2 frees the node with kernfs_free_rcu() on that error
path.

Each bug reproduced in QEMU with KASAN, lockdep and kmemleak only with
added delays, plus a forced failure for patch 2, and the same runs are
clean with both patches.  kernfs_test and the cgroup test_core,
test_kill, test_pids and test_freezer selftests pass.

This is against vfs.fixes, since the recent kernfs fixes went through
Christian's tree, and it applies to mainline as well.  Thanks,

Josef

---
Josef Bacik (2):
      kernfs: deactivate a new node before publishing its id
      kernfs: RCU free a new node that was already in the idr

 fs/kernfs/dir.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)
---
base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
change-id: 20261202-b4-kernfs-new-node-cfcf607114b4
