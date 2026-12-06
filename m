Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525330;
	b=cDTQCmMNlwIsGap1w3CE0cq0LieYLCYUN7pR1UBYPv2dcuOe0o7IttD3/wBwz0WXo6kB
	 YHdgDfJ+xgncAwVPrFlh3hVzfanTeWZkRpe5E08aBe6VEMt3uLF4S68w3Z8IIIMqCsbb4
	 j6Tt94iA488OciMfIwPiBO0+eWQ0r6FtjvzG2LAGL5zR9uixouDhMYJflCiRjGpddUEAS
	 3OYhW4oz40kCjhSmrofAua9pS6Zq1pgDLlZLQMj9plkzcipZtxhetU9oPCdXaF9lQKEJr
	 htYcwmbQceDYexijSW20AjqZv62DppqzQuOHt9F5DM+vdU6hiqRtsUUMFHzQPDyt/9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
	b=o57cf//6hJKgo4NZALar7SqkG++5AcjweYepe1mS3Jc7wNtHcBBFcq6qw8HvQA/nWB+F
	 ZotI6Fhw1SMgECJsWEe05cYY60pajoTUJCnYxoS1qnpRGifIkQL+QZHeTBhtv1unrjYi6
	 dzopkUGg5QDN5q0phD2fQwAfp7tAWoMrVqb3ZWzVS122SrkoLDRQFFNMsfgONvfWFbgTD
	 yaaE2pWKiB89nFNUeKfGB0Sj1ZgYGfovCZKHO+jO9ApzjTRdkssg7MGj6MMo3EWX+oadk
	 n7xWUOnBdVKYtBjgT+yyo1IBFe6wA8RiPFZ7lSYfmvQ701yxLgeXS1EWmjQ8qJirvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJo2awj2;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FC6606A321
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 02:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38FC6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJo2awj2
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so985671a12.0
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 18:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525329; x=1797130129; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=ZJo2awj2pZiMDUWJJqb8B9N56wAUS63N2i57jCtK9+uoSYrI5A6RkIHOfcdzVuYbfF
         GQ85I6A9udAMoZ+jfhuu2tkBESEjC8y0DcuY+G8qZha9j4RSHw07pKxsGPOMvz9RKDBn
         +uKQMjAU466PYJZQCXEObuEP2wcCh05DQ0mkvs33bOSBjG95Gyc6HgSjdAXFHSWgH5ck
         jo6rXJpuTZKksoxyhh3oqn8pqVi5dXGDtxMk4ZwUDz6L6JnwelmoDEqJK5EFvNpAYepR
         cVhFlLUUWqkfkVKWALVglszWS+u4p/TpffIhGHghFmZrNfonW2C4XiOY9XtC9OaPpZcS
         8sLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525329; x=1797130129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=ymxge8yfLxr5f43xrZp4POLaRoCFI64hIcBneuFfKOIYORSbgjz1JmzEI9yCWra3d/
         GHShnzpSlFNdhX4ubH4hQmSf1shF52368HdQNywF83zDiSj+PAIVl9cOvA9xkeF1Lhn9
         LYYee0x65Rzg6O0r76OyHlfHDNGdC1YkSGnWFi8V2izBciyGQ+iUJH3I06jadl+cGFZw
         /9hQFh3GlaHWTsI5shyQIgwicqcxJGGjAN810A1ojgDBRkbT/0rDkw/M8HKcCcDdNn+d
         c7mxxY6FHJ+SEsmFxPu3ihADYTlZ1CJ5cJTTa8vtzOiwQ/4n3sBFy5pU4/y/sM8/gIia
         +4Zw==
X-Forwarded-Encrypted: i=1; AL+hErF6R3aO02inu34e9eDmvB+feuLhb1itqgqo0DpwJKN2Dc2NiC3PCsbysCt1/vKignBYO3VcABbHOo4U+g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+9/zRRw8i6ucmU+wFN/hS3MjBWibmQV47msW2gmjb6gXJaQlQT
	cR5SBSq+lWJ+5k7yA8tlGYS5/ZuIZsScc3WjUql+rcV4eL2yTZDgAZZo
X-Gm-Gg: AZFdTZdCpmkIw6a1Py6LQwIvIpRCWPiR4aHfxGt6f11j0R7CX43psDYBpvCVRPqDJRz
	s4byhiYdFfnM5QNcIR5dYthQxqoNbe/Rb47afLV5nfuholTDmdhT4G8QkqVHakhN2Fz792Lp+L3
	V8zOLIRcRW7PtfkWrZQjwzJUUl4dJYOxdxThdSO4H+srqc44JmgAWczs0v5xomxHZvQtwuT2Dj/
	3UjSQ1P5DoJtYs6lr3fIb0vGh3iq+hxp4XoI78MQiU83cPrZVbFEGxcIjdZ6pHO7Up8kGPs7CL0
	UkaY/K7HrRy67HAMczB3fbOtG8EZO7umKkk9gdSHn4oJXypwBIY8V+6nVh370YKOHtAb/2d+tla
	bGQnVuGxhNnunf1B9g9J/sHUYRh0/4CB4Nw47wer2THCY31XBttYDM6CVx2y3dzFds4oX2QNYVT
	GR/RTb0NSPf2joALnO9cocOt9FoVs2brB6o4CmfuLX60VQiNn3x6vtKFZNDsXluXw/apd/jVbDu
	iruq474y93UscayvNLqGjiOL2JnPblDRarrRemMcz08tEC9/8nzXpXKUyqagHmEibuaZdHUxoCI
	kLHPwZ2eL+8EvhrxfhQcMetGSAMYZuBBI2Tah7CO5MnKNzYFunYg8yci40HiSnqOvAwtwFhdycf
	P3g==
X-Received: by 2002:a05:6a20:431b:b0:3eb:4b16:1afb with SMTP id adf61e73a8af0-4156241af35mr6976789637.56.1796525329430;
        Sat, 05 Dec 2026 18:48:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 10:48:32 +0800
Message-ID: <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

component_match_add_release() transfers ownership of compare_data to the
component core so the release callback can drop it when the match list is
destroyed.

If __component_match_add() fails to allocate the match list or grow its
match array, no entry is recorded and the release callback is never run.
Later add calls after matchptr already holds an ERR_PTR have the same
problem, because callers batch matches through void helpers and have no
return value to act on.

The stored ERR_PTR can also be passed to component_master_add_with_match(),
which dereferences match->num before returning an error.

Release the compare data on add failure and make
component_master_add_with_match() return the stored error when it receives
an ERR_PTR match list.

Fixes: ce657b1cddf1 ("component: add support for releasing match data")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/base/component.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/component.c b/drivers/base/component.c
index 655d68deb5..6b84ce9581 100644
--- a/drivers/base/component.c
+++ b/drivers/base/component.c
@@ -356,6 +356,14 @@ static void devm_component_match_release(struct device *parent, void *res)
 	kfree(match->compare);
 }
 
+static void component_match_release(struct device *parent,
+				    void (*release)(struct device *, void *),
+				    void *compare_data)
+{
+	if (release)
+		release(parent, compare_data);
+}
+
 static int component_match_realloc(struct component_match *match, size_t num)
 {
 	struct component_match_array *new;
@@ -387,13 +395,16 @@ static void __component_match_add(struct device *parent,
 {
 	struct component_match *match = *matchptr;
 
-	if (IS_ERR(match))
+	if (IS_ERR(match)) {
+		component_match_release(parent, release, compare_data);
 		return;
+	}
 
 	if (!match) {
 		match = devres_alloc(devm_component_match_release,
 				     sizeof(*match), GFP_KERNEL);
 		if (!match) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(-ENOMEM);
 			return;
 		}
@@ -409,6 +420,7 @@ static void __component_match_add(struct device *parent,
 
 		ret = component_match_realloc(match, new_size);
 		if (ret) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(ret);
 			return;
 		}
@@ -516,6 +528,9 @@ int component_master_add_with_match(struct device *parent,
 	struct aggregate_device *adev;
 	int ret;
 
+	if (IS_ERR(match))
+		return PTR_ERR(match);
+
 	/* Reallocate the match array for its true size */
 	ret = component_match_realloc(match, match->num);
 	if (ret)
-- 
2.54.0 (Apple Git-157)

