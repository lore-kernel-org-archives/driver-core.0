Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249478;
	b=2+tvL2c+FuAN9Ub5qyJyOPmhfEoGxbuUjzm/g9jpjvEl6N1rQ8ghE1kCbGOthnpDDNnG
	 1xCFQ3QzrUKHwh4UCQzu6SovcEI87goLKepesX6nezQshhA32T+1wNJ24rWNA9eCoBUQC
	 exYEQx+QDMHJo4xvI5hIaxPsR4dBl7IL7DzFsdklNCXK6peJJbKIWtU1wo7F1Top3BcQS
	 0TTFu/ZAZKcznF8Ht1DKmZuZR+EBp2M8boLWIUzmfj55vDmGvNBnFce0sAErKowAC8877
	 7li4rS1X/iARiuBidUv5tFNDrDiSYjcWK4SThk5TdatgY5XbQRiYTNM9tptJpNxarkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mkG0GAYu1dJmGU7ECE2sbttV4FGc3RZpp4YwLFtAG2o=;
	b=bZqXyI7tTK4RfBNAF0ajzot3xglopbAe7JJ56HPzr1pnGK4/NY5wDwLnxmCOrQ3+k2WC
	 YAJK8kAkpmw8Zsg7C2msZt3pJDg6j6XZtw0NPdmKSQccqOryPM3TS2A54Q4KiDIbdYEjZ
	 QhRNVWeCk4LFnBxHQRSWkvqhOlCH3ySPdKNwpfPngFYH6XRAR8G46tZO94NrvZfAmQAKV
	 SMGuZURU4nL2gjeCzUTTi0oz6Iy+iM96m500tGd8IPKdLNKtNmSr1zivJrEB0n4rzLnSl
	 aD2zqqhd9tTnBC24x/M5jQxXu36HCpMxDK3jVOUb6wPIPoEIULGe4OHUtAME8wIStzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SD6PcHim;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7EE606A32D
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 22:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SD6PcHim
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 55CD8205BFE;
	Wed, 02 Dec 2026 23:11:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796249465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mkG0GAYu1dJmGU7ECE2sbttV4FGc3RZpp4YwLFtAG2o=;
	b=SD6PcHimJOOotCyCVcTZ18raGCptHNpOaTBBuFqZO7Fher/Hr0KjH/u7ch+PTNt/O+MnkS
	4mU8WllbNTe9NeVowmGV/sfVk+kteiXoGQwLLVmbmZK/yBA2wm6nla3+P2J5Yfb6YBmzl6
	TuLATgYBlVi+CGOOhXwY5l3Jxbf5o8nhyjSzHaQzgbUp9wUNAQ2rL55K0PdKsTRjSF1TtS
	s9mx4tuW2UUtc1nhEoyphRn3NvjsXfJIvEj6C3RW6oA9UIloNsZ6KtdkPnN3I8l3WnU3zX
	M0YMnrlIG9uVK0GIDEcPSaBC0kMxnn477vcX2qWeW7wZStHs1C/R+sVSRNOmtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796249465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mkG0GAYu1dJmGU7ECE2sbttV4FGc3RZpp4YwLFtAG2o=;
	b=GwomNrPukQgKQYrti/QM845LfVB7ENJKR6baAzuh2uw9rRcxm70PX2v122hxS3rnAVQTra
	j/E5Gak9I8L94iUK0zGvxKnZd2If9CY2vvBVgx2A/WvlypOplKs9QrpsgpSQTM7wyDFuhr
	J3zdEdAd3TrHSIzdKCDpIiXcwcrbAOtFHRNTiHRg13JGihk9/f2Y0Hh9U8e+RCIRXrT3w1
	6s8KEX6mcpnukaGMxSbsKuJ78S1DRqic+KNbTXvqfKMcXUx6Lr6n6y5Jqf3s94sLRRmOxc
	X1a9e+mDfGGWqlUQSHavi91cZYtaru9ZCTPKho/QnC1vGbP+3gp+zrHHmFiqKg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796249465; a=rsa-sha256;
	cv=none;
	b=HaMHCosWwmJ2HOU6XMLsc1Vu9HoZMKQ6Hlw7KC5tOArDAU/lSURMQfRz0iTJ2ffSdT5+c5
	eySD9oGf1ZqqSBUy3Hw1jNVJ7ZW1ffvsGzTHS98M4udV0Chu2chSC6EkmcWt5LykyFAtJ2
	nidBpVDYhFAwSVnRJ+wQBzsd5TO2E9HfClGcX3vKe00PcamF/p66YX3JUmSqceSIurCQCB
	wcOnEZ0pnvlm7vG6FHS+cRSL3MZbHeRzhMO/8NuTw1VaugN9ainH9vlFuHPWu9p7SVA5cB
	dcSKIlYAqldWp1+tSz6h7D6kKeCU4xSjB2h1bvHZO0WGzTAJ23NtsfxacJcLRA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
Received: from dude02.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::28])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <l.stach@pengutronix.de>)
	id 1xYsXZ-002Zjf-0e;
	Wed, 02 Dec 2026 23:11:05 +0100
From: Lucas Stach <l.stach@pengutronix.de>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Russ Weight <russ.weight@linux.dev>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel@pengutronix.de
Subject: [PATCH 2/2] firmware_loader: expand firmware error codes with up-to-date error
Date: Wed,  2 Dec 2026 23:11:04 +0100
Message-ID: <20261202221105.943808-2-l.stach@pengutronix.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202221105.943808-1-l.stach@pengutronix.de>
References: <20261202221105.943808-1-l.stach@pengutronix.de>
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

From: Marco Felsch <m.felsch@pengutronix.de>

Add FW_UPLOAD_ERR_DUPLICATE to allow drivers to inform the firmware_loader
framework that the update is not required. This can be the case if the
user provided firmware matches the current running firmware.

Sync lib/test_firmware.c accordingly.

Reviewed-by: Russ Weight <russ.weight@linux.dev>
Reviewed-by: Luis Chamberlain <mcgrof@kernel.org>
Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
lst: Rebased to 7.3 and updated sysfs documentation.
---
 Documentation/ABI/testing/sysfs-class-firmware | 2 +-
 drivers/base/firmware_loader/sysfs_upload.c    | 1 +
 include/linux/firmware.h                       | 2 ++
 lib/test_firmware.c                            | 1 +
 4 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-class-firmware b/Documentation/ABI/testing/sysfs-class-firmware
index 0a7dcd771041..5023d70dce11 100644
--- a/Documentation/ABI/testing/sysfs-class-firmware
+++ b/Documentation/ABI/testing/sysfs-class-firmware
@@ -30,7 +30,7 @@ Description:	Read-only. Returns a string describing a failed firmware
 		for the status sysfs file and <ERROR> will be one of the
 		following: "hw-error", "timeout", "user-abort", "device-busy",
 		"invalid-file-size", "read-write-error", "flash-wearout",
-		"firmware-invalid".
+		"firmware-invalid", "firmware-duplicate".
 		The error sysfs file is only meaningful when the current firmware
 		upload status is "idle". If this file is read while a firmware
 		transfer is in progress, then the read will fail with EBUSY.
diff --git a/drivers/base/firmware_loader/sysfs_upload.c b/drivers/base/firmware_loader/sysfs_upload.c
index efc33294212f..82c4b1fedf4c 100644
--- a/drivers/base/firmware_loader/sysfs_upload.c
+++ b/drivers/base/firmware_loader/sysfs_upload.c
@@ -28,6 +28,7 @@ static const char * const fw_upload_err_str[] = {
 	[FW_UPLOAD_ERR_RW_ERROR]     = "read-write-error",
 	[FW_UPLOAD_ERR_WEAROUT]	     = "flash-wearout",
 	[FW_UPLOAD_ERR_FW_INVALID]   = "firmware-invalid",
+	[FW_UPLOAD_ERR_DUPLICATE]    = "firmware-duplicate",
 };
 
 static const char *fw_upload_progress(struct device *dev,
diff --git a/include/linux/firmware.h b/include/linux/firmware.h
index 0fa3b027f02f..86a2f010e0c1 100644
--- a/include/linux/firmware.h
+++ b/include/linux/firmware.h
@@ -29,6 +29,7 @@ struct firmware {
  * @FW_UPLOAD_ERR_RW_ERROR: read or write to HW failed, see kernel log
  * @FW_UPLOAD_ERR_WEAROUT: FLASH device is approaching wear-out, wait & retry
  * @FW_UPLOAD_ERR_FW_INVALID: invalid firmware file
+ * @FW_UPLOAD_ERR_DUPLICATE: firmware is already up to date (duplicate)
  * @FW_UPLOAD_ERR_MAX: Maximum error code marker
  */
 enum fw_upload_err {
@@ -41,6 +42,7 @@ enum fw_upload_err {
 	FW_UPLOAD_ERR_RW_ERROR,
 	FW_UPLOAD_ERR_WEAROUT,
 	FW_UPLOAD_ERR_FW_INVALID,
+	FW_UPLOAD_ERR_DUPLICATE,
 	FW_UPLOAD_ERR_MAX
 };
 
diff --git a/lib/test_firmware.c b/lib/test_firmware.c
index 7459bba65444..a822d9641eb4 100644
--- a/lib/test_firmware.c
+++ b/lib/test_firmware.c
@@ -1134,6 +1134,7 @@ static const char * const fw_upload_err_str[] = {
 	[FW_UPLOAD_ERR_RW_ERROR]     = "read-write-error",
 	[FW_UPLOAD_ERR_WEAROUT]	     = "flash-wearout",
 	[FW_UPLOAD_ERR_FW_INVALID]   = "firmware-invalid",
+	[FW_UPLOAD_ERR_DUPLICATE]    = "firmware-duplicate",
 };
 
 static void upload_err_inject_error(struct test_firmware_upload *tst,
-- 
2.47.3

