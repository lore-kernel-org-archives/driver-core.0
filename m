Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220456;
	b=gaEPUoohrYUSVzdVM0Rxu0lHj+Ye5B1JI9kv+npCKAiraBWnLwxP9OM4FihqxSRnWhhp
	 EFArfSfRkgw0pMozzFth+rAAosEbVf7Pc1P1Zx7pteBB6OEzGGnTtn+y+s6AqJJEoaYgK
	 VNx70+qA0ez/9m2JmCUkGhkVUD40d2KkcJhLLVtPKXt5tvZZngUqZnPH65kHHHEGEz9fn
	 66x2OsdLa7ImBq0g2eaSXmdWJxUoxJT2rd80t6/uuOKCSUxMyqZREuCPYKNjzBSEGM83E
	 nS9tlMxV/Ve8NxzueecbBrEtOcQk9wlLoIXousHjWC4RLexjhwbmU4RDe1XL/kB24CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=f5FjAGT/R4sVjtNBkdaEop0Q045jhWJVMlOtcW5j0BQ=;
	b=uYQ6olXMYlVD6+EbAR/MvbXtHC6A1+5y8NKQ+Wic5kCYvVTQgDwwkF2lQ8HlyIABBVza
	 znyGCbsEOMUHcKVlGH2XQnTOnjEn6nObSGiesSMyspNfXor858n3A85OlZ9SJ4SwCmI/w
	 5aZg9I7sTgu1tzkcIl0atN4k5cuWy5kFxFmGp5x3+LHtL0oAtf8Nhob9J9BBgwCCCs3p5
	 Hy/HXV1cyk/LyKdf99AGu9CqTLIGCRNILqgWNoRKHzo7JCdlTNYDKC2K0uj/+LjCCbQt9
	 gV+uEdG7YNbpy4qcfrkOMmPxbGUvEr0Sjp1dnZp+l5O7YEJ2bJB6IFRoqR/J+MspxQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=PDRwqUcw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCF5606A31A
	for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 17:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=PDRwqUcw
ARC-Seal: i=1; a=rsa-sha256; t=1798220443; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=APwCoRGpG5y8Ep+81CBQBv5d79QtEVBcRD8Ed0+2Drw2XES5vtawX+6nAs+f1LS8F7rxb8vyw+CxCYPm+kqCMrWpHVsbQx268jRns5c7S18BzreF0A/RtouCR/nJ6A54/tnC2O+t12EFqBM/mgGMJS3mo5J+miVb5bfPWG9duLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798220443; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=f5FjAGT/R4sVjtNBkdaEop0Q045jhWJVMlOtcW5j0BQ=; 
	b=TbAETFF5wdapY+DYtS5nuFIoPz3Df0MWDnYwQeMmFr5U3g4yVfnvMtD/xMgjztSwxSQMx7QMbmC4WqAjbJ3a5Rt/++HXIj43TgYSfjl9ZqfurDK22u10JDX9MRS5tEyuM6UM/wUbmCabk0gN3VYxPHOwzaAx36mw0FOVXGl3Z4U=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=PDRwqUcwFaaUiBB9IqcVQyxk/r9ptjMtk2RikTAb10AdX6Z5YgkSSCzxVWZ4cHzG0q0A0/5gqBVM+SBamCeDDD/IvpSOUGCwmoZhzfyVl5GJtOiDDkg69L24skEsSwFBfWN9FUaUlGaqUBFvBp8vG3IVP6iIczVEzdag5/rJKMs=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=f5FjAGT/R4sVjtNBkdaEop0Q045jhWJVMlOtcW5j0BQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798220440953458.3120756479318;
	Fri, 25 Dec 2026 18:40:40 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	dakr@kernel.org
Cc: u.kleine-koenig@baylibre.com,
	arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rpmsg: char: Allow binding through driver_override
Date: Fri, 25 Dec 2026 17:40:39 +0000
Message-ID: <20261225174039.3339366-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

Since commit 9472d33e3998 ("driver core: Disable driver overriding by
default") a driver has to set .support_driver_override to be matched
through the driver_override attribute. rpmsg_ctrl and rpmsg_ns do that,
because the kernel itself binds them that way, but rpmsg_chrdev does not.

rpmsg_chrdev is bound that way from userspace. Its ID table only has the
names "rpmsg-raw" and "rpmsg_chrdev", so a channel with any other name
gets a /dev/rpmsgN by writing "rpmsg_chrdev" to driver_override and
binding the driver. Commit 39e47767ec9b ("rpmsg: Add driver_override
device attribute for rpmsg_device") names this as an important use case
of the attribute. The demos in OpenAMP's openamp-system-reference bind
their channel like this first, and exit when the bind fails [1]. It fails
now:

  # echo rpmsg_chrdev > /sys/bus/rpmsg/devices/$dev/driver_override
  # echo $dev > /sys/bus/rpmsg/drivers/rpmsg_chrdev/bind
  bash: echo: write error: No such device
  # dmesg | tail -n 1
  rpmsg $dev: Denied matching to rpmsg_chrdev via driver override.

The driver does not depend on the channel name, so allow it.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Sonnet 5.6 subagents.

Tested in QEMU with a module that registers a fake rpmsg channel: the
commands above fail without this change, and create /dev/rpmsg0 with it.
Not tested with a real remote processor.

Link: https://github.com/OpenAMP/openamp-system-reference/blob/4cec7f818eb2077ad46851c2a909eaba750f8b92/examples/linux/common/common.c#L66-L138 [1]
Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
This is the same kind of fix as the opt-ins in "[PATCH 00/10] driver core:
Follow-up fixes for driver_override", for a driver which that series does
not cover. As the commit in Fixes went through driver-core, I suggest the
same tree for this one, with an ack from the rpmsg maintainers.
https://lore.kernel.org/r/20261220231616.2142382-1-dakr@kernel.org/

happy holidays guys!

 drivers/rpmsg/rpmsg_char.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/rpmsg/rpmsg_char.c b/drivers/rpmsg/rpmsg_char.c
index fb03adac5fd8..75f6c3effb7a 100644
--- a/drivers/rpmsg/rpmsg_char.c
+++ b/drivers/rpmsg/rpmsg_char.c
@@ -583,7 +583,10 @@ static struct rpmsg_driver rpmsg_chrdev_driver = {
 	.remove = rpmsg_chrdev_remove,
 	.callback = rpmsg_ept_cb,
 	.id_table = rpmsg_chrdev_id_table,
-	.drv.name = "rpmsg_chrdev",
+	.drv = {
+		.name = "rpmsg_chrdev",
+		.support_driver_override = true,
+	},
 };
 
 static int rpmsg_chrdev_init(void)

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.47.3

