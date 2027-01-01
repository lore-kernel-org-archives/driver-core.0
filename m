Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780744;
	b=HiXTCSwEqDe9AXd/tANrg6lMXtzwbI6f7bG06oeg+8oI3uM7O/mqLA2iC33kPS9zIueu
	 rwCygrX/QY7ksOW4PPeRmQKtMS+qGM1j+T/E/tjgkyhHOy7IdG0KxdaReOOLadVm68t+S
	 rhGBHocoRwkYYKmQRn+/Bwgj5bVC9sRhFtxhxjHYaLjz2Atds0LnBOC5wGguUwjhQHvtm
	 P6IOpP3KmOBn4OY0B/g7yVkGRtk0tBBVEK0LL4rIgyg+7SzGF0BHwfSGBnTb9uypnzDim
	 XFVsTR7bZTGScOynbWIxPWndEb21WzeZlt/u91pCnOQrgG9ROFIsK4iyHJ/RPXu1d7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pVi+UO3wpIsnSLeue8UUaq3eUdU729vW7CSQ6nArXZ8=;
	b=fRPbkarT19MImyg69m3daXdYaQhLlxdNF2TU0YEJBEZez/i/c4KMsbymVo4H6v1cmyT2
	 LvwzwbPisczdqyFcSD4FIbA4lGGmN1/omqduM2kjkOMTaRTnxW4OOFxcuMTQzEz8Vusqt
	 8xKgtxBw30CnZ2fbvpSDBcEMDZkxyGbGB4cXrcRBCf/lR5L9LwwxPAMn+hD4PnH2hFFNR
	 Z5aXXRIyIn7TPQRQ/uiEQrw8Ftv0Y1vLhcEpI1zqKhZ6JaF8UNE1Nu1MmILEMSuhmlV5p
	 erdoBB0MxKZeY7y8XfzQLR/UfTaw8SoWyKtFK7FtiQXM3AJ8j4LGtUN4r4RBiIP8jGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkCGMSV4;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C619A606A31F
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 05:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C619A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkCGMSV4
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac0bf9bbfso7860605eec.0
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 21:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780743; x=1799385543; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVi+UO3wpIsnSLeue8UUaq3eUdU729vW7CSQ6nArXZ8=;
        b=VkCGMSV4llF7if7RVvNTvxufAQK5YuLNUndvY23t4YTcqNMXKyWoHz9pT0aJp4rt67
         LPvpnxuOH4Wi0eDEpz7gxxCYAlsZKs6QdvCrS64xBrXRuMO3+vDY8O2N1eB7lDfbOoqq
         xFUoBFkfancVt4UXTXeBxFNKYXvmL2ye5sROxzO7E2nn2dvj5N76lhl7qOlM7rIR50ZM
         tHpppsixw32zB/z8Lei9kAElns4l4/eyP7IONC4qVzUpp7PQylwoX8sTwAwA/e8z/xTk
         gsg9Y/zy9ID2wSU9GRcdxTaO1vodMBnI4/eTCGDxUth/MiIPxCp0ZR7ZveiCqa/AK1ag
         O7qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780743; x=1799385543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVi+UO3wpIsnSLeue8UUaq3eUdU729vW7CSQ6nArXZ8=;
        b=JWEaydvohBLFwrUnKvYn4vtu1NIaGe8JFmVza1PJA+r3e+Uyn308nizRab3JKHHa5I
         9YZXdmiS3cg+w9f/9M+GqYJ3eElvDXRDLRdJ4DMSXVXPr4eQHKoug4OpMz1AJaq7jCdP
         ntv3W0Bg0OcSM8tSqzvyn0iATLytsK+qiUfK6DQeXM/o23OhwDkDKNeriUEJJ2ILrqcc
         pjBjfZg81JvThsvVbjufY8JPAUesMeAx186dxNmSeRE66hWl8Y13rB3xaIDgJF6djch0
         C9UzX7oNI8WVHPZyWaN7h15gG85wFUXdG3fcHIDD0YzNhjLa97fULT6GIGbvXz94N/M4
         xxiQ==
X-Gm-Message-State: AB4q+uF56Y+kB8c15uQr8d1f46McRKe0eYPiZu6y16ldomLpQwGpdkzE
	jBEPEdJoQuGYzgjqTYzjUVqJqJa3cN6szaMSSSJMJISDcNumynlMoTmk
X-Gm-Gg: AZFdTZenfQICfExloQTSABzwCCVx7KL0fIwAYzq4zL3dCnan3zd+n53Uq7texVVHEc7
	mib2mHOQ4k0gttj6KqkDlbK3hWkW9bL/Xz1jzll4AhLc7WFeOpcX8sU58cmKJLl5Z84y5NVAlnf
	8NlKw+R3O6y8XZTZZmiMR2qLMyiXhqtyRitTkbD6QX2WZ3kIfHLoWLdAylODEY1bC8/P3PQP5UU
	Rj+e4sCymJJaybLXapBuI1KYOY6UmhqbiOwDl48Ou0JgOG0k/PSCgcoK9tgLWl8fHVkNFRcLlMJ
	/Ro57LrYz4hdxJrTuEYs/l5a2z8o4etFxEYGwbO8M2Z77Y3tojDKEFr0BhS3X0wTXf0RG1lekHV
	0fmkNT2Qj4NecNQJ2+XHF+J2bixwirCd91V3y7ZwN2m5JLFmO9krs9bo/+jyaigxPQRrpitQ0PY
	7PNIIUp5ZMFOYuJmmle95d68OcHJBdLxeZLiqOkGA0a7O4/k9y2YZZH/Ma27iHUug7sLubzI6gg
	O0NFl+4JXCJWQBE45T33d+otJ4WVaZNQZ3NclcB83Zu9GyrYlDiQohe7TfZsBhxzvRDK5VYYE3j
	OrinwFd1pbfMJvLSTA0kpek5c+8OCwLH3A/6+Z3siG7OfigP0sZMMnqkOA==
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr30048311eec.12.1798780742847;
        Thu, 31 Dec 2026 21:19:02 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm83451201eec.29.2026.12.31.21.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:19:02 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: [PATCH v2 2/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Fri,  1 Jan 2027 10:48:37 +0530
Message-ID: <20270101051837.150966-3-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
References: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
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

device_cache_fw_images() iterates over dpm_list by
dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
__async_dev_cache_fw_image() using async_schedule_domain() ->
async_schedule_node_domain().

However async_schedule_node_domain() falls back to executing
the callback synchronously when its GFP_ATOMIC async_entry
allocation fails or pending entries exceed MAX_WORK (32768).

callback trace -
	device_cache_fw_images()
	dpm_for_each_dev() -> locks dpm_list_mtx
	dev_cache_fw_image()
	__async_dev_cache_fw_image()
	cache_firmware()
	request_firmware()
	_request_firmware()
	firmware_fallback_sysfs()
	fw_load_from_user_helper() -> acquires umhelper_sem
	fw_load_sysfs_fallback()
	device_add()
	device_pm_add() -> again tries to lock dpm_list_mtx

Since the current thread already holds dpm_list_mtx, this results
in a recursive locking deadlock.

Fix this by using async_schedule_domain_nocall(), which fails to
invoke the argument function synchronously, when it cannot be
scheduled for asynchronous execution.

Fixes: 37276a51f803 ("firmware: introduce device_cache/uncache_fw_images")
Reported-by: syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=c9af8e2acaca3ba57cd9dacb08ad55cc0a317f5e
Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/base/firmware_loader/main.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
index 24213a0ea831..28fa75cab930 100644
--- a/drivers/base/firmware_loader/main.c
+++ b/drivers/base/firmware_loader/main.c
@@ -1512,10 +1512,14 @@ static void dev_cache_fw_image(struct device *dev, void *data)
 		}
 		spin_unlock(&fwc->name_lock);

-		if (fce)
-			async_schedule_domain(__async_dev_cache_fw_image,
-					      (void *)fce,
-					      &fw_cache_domain);
+		if (fce && !async_schedule_domain_nocall(
+				   __async_dev_cache_fw_image, (void *)fce,
+				   &fw_cache_domain)) {
+			spin_lock(&fwc->name_lock);
+			list_del(&fce->list);
+			spin_unlock(&fwc->name_lock);
+			free_fw_cache_entry(fce);
+		}
 	}
 }

--
2.56.1

