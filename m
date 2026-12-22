Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983148;
	b=sFWJA7Ct50tiQ2Jp6ef7CwDVvwY0mjhzwgH3l+aXecn5oXJMG9v5L/aUcdkDca5BN1T5
	 e+FfXKCb+nLSnzuBxQmosavlqhCZJCuVzc4eIinIWFTqv1zegZbxNyNliWbHQsWjiiaFg
	 gWx6qUqZVE9H9I0OtazLVGRCeLZ2wtWU481sqJTo8REeOnbQcJPIe/N6AZtyMx4yulDvj
	 LWRPMb8t5xwWrrb48sf9u04Wgrga9a9nVs31a5Zl6TN9iT0Df7rLDpsQTTbfzgSQqFiIB
	 1NjhXBSbW2d7x3ccRgbBqlSlYiDlDtyfv6fuNPKkj722KgL3NmiK0uDb23M6hGcbANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cLOuneANbho0DAJNm4WVggVR8SHs7y+g8OubISWXrA0=;
	b=39LlZAm0N0qBm7sfi+VbpIQAXD5yWqBpgRaASxCU6ApwWEmk/CbHoupFTaTFG4bya9oL
	 /B5ju+VR/steraJA4fYxExawAkPn4HSdSbvIcLA2SGkWVmNMiROXyfjwkmBCtlixN6MfJ
	 O6cI8Fn5bUruG1zgYYzNW2UGZiJFAn5sYVCKgGyym6czDayJn24OQWakoaVKq1bxc1Sp7
	 U+jX1kvGugiwFloTvZNaXV17s4WdJYN3+cHqe7lSgreYtUaN36Ou6Qzwc6uXp0DOxc/c3
	 idpxxDkpCfos1pEiItwfcnfLMzArRZYvVNCpiWkwrBbMlGHC1Gbk+kgNUvUI9IH6ciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SEmrmYpD;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA64606A336
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 23:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA64606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SEmrmYpD
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so1430161b6e.1
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 15:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797983146; x=1798587946; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLOuneANbho0DAJNm4WVggVR8SHs7y+g8OubISWXrA0=;
        b=SEmrmYpDMc1UoSqEajiFZZgxgUKfqqp7MNgdmxs/Cms5hXzaE6nylPp9fq2RZcp7bl
         33UAOtNsypBfJjCXFh3Aw4nWRziT9cQ7z2p3AWWMrWTGjcYQum88HRwu4y251o5m6TEr
         7V6PjpMlsJF+VIQ3thyd2uwLz9xjtlw/Is5cEQRWRc0K5C2Kfk75hcqoRQqKZQho6+lz
         4gNHjzoLPoKFxq1cR+h0bJi9cPK+1RnAfWSoFiLrJmFJGRErOWZ7SPAnF2oodIJy8X4V
         i3rUO/Fq6unsQFXS62qQE0RXcqzvmJiR8s5CldzPi+0w5jNt09JCGk0h0LijKhY6U1pe
         Ow+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983146; x=1798587946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLOuneANbho0DAJNm4WVggVR8SHs7y+g8OubISWXrA0=;
        b=YtO72ADyMLqUz9wUuMs9HAMbGo521UmF8F20QkDOtROcNY6eHBFNo60xl3cZ1Fl40d
         /hTgcetFROU4x63ym06+5LfN9nzoX8ZujYWTwTXMNNFPxVVMsvSGfL5aagVhhS2ZCyOx
         jTnp6la42zdbb/G5smAHPzNR4A/SW9vIUxtWAXOrhiJivETowjNBl2vEVupm1pbKBfGJ
         2g7uEDeGxW3i69v2TSbrh8xNoWyyVRoHnI+UF3FXkEcEZkTAsS6Pbq39UJqa0lLQsLa2
         5plhOcN5aB9O03A6gpQ83f6g63k1Jb9v3dUWBMuweMPhpCqCuAAMSZpmJjPajMib7nBA
         GW2w==
X-Forwarded-Encrypted: i=1; AL+hErFQI1ZX9iNRkBtHY3yJYv0+RappVUP6fOjUIf+hOthNHm3qt5XqenUtPCsJBIxEI4xCghTJK9RdCkigFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEmnlWCeVkCHFTLtS8YIdcvTZI8us5evemAW0xNW6yQbiVkxQyN
	15y1MKm5NgMJY38kGaKBw5mcrllx6OvQ7Us3VHgymaT16Z0lNcTDSappuzEvfxX5id08bHxg/Q0
	X0KJsPI4zWaWbQXeNk85AV+AZLEDHMg==
X-Received: from iogp30-n2.prod.google.com ([2002:a05:6602:c3de:20b0:9c7:5697:9ad7])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:299:10b0:586:429a:9e5f with SMTP id 5614622812f47-5899d0adc7emr2349777b6e.46.1797983146336;
 Tue, 22 Dec 2026 15:45:46 -0800 (PST)
Date: Tue, 22 Dec 2026 23:45:42 +0000
In-Reply-To: <20261222234542.3626363-1-zhenwenliang@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261222234542.3626363-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222234542.3626363-3-zhenwenliang@google.com>
Subject: [PATCH 2/2] USB: usbmon: don't let a blocked text reader hang bus removal
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org, driver-core@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"

A read() of a usbmon text file sleeps in mon_text_read_wait() until an
event arrives, inside the debugfs file operation. When the bus goes
away, mon_text_del() calls debugfs_remove(), which waits for running
file operations to finish, but nothing wakes the reader. So a read()
blocked on an idle bus makes the removal of its host controller hang,
with mon_lock held, until the reader is signalled.

Register a debugfs cancellation while waiting, and have it wake the
reader, which then returns -ENODEV.

Reproduced on next-20261210 with dummy_hcd: with a read() of
/sys/kernel/debug/usb/usbmon/1u blocked, "rmmod dummy_hcd" hung in
debugfs_remove() from mon_text_del() (hung task warning) in 6 of 6 runs
until the reader was killed; with this patch, the read returns -ENODEV
and rmmod completes (6 of 6).

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 49d200deaa68 ("debugfs: prevent access to removed files' private data")
Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/mon/mon_text.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/mon/mon_text.c b/drivers/usb/mon/mon_text.c
index 4c8e2518e407..5a239cc00229 100644
--- a/drivers/usb/mon/mon_text.c
+++ b/drivers/usb/mon/mon_text.c
@@ -89,6 +89,7 @@ struct mon_reader_text {
 	size_t printf_togo;
 	char *printf_buf;
 	struct mutex printf_lock;
+	bool cancelled;		/* the debugfs file is being removed */
 
 	char slab_name[SLAB_NAME_SZ];
 };
@@ -477,20 +478,40 @@ static ssize_t mon_text_read_u(struct file *file, char __user *buf,
 	return ret;
 }
 
+/*
+ * Called by debugfs_remove() when the bus goes away while a reader is
+ * blocked; the removal waits for the reader to leave.
+ */
+static void mon_text_read_cancel(struct dentry *dentry, void *data)
+{
+	struct mon_reader_text *rp = data;
+
+	WRITE_ONCE(rp->cancelled, true);
+	wake_up(&rp->wait);
+}
+
 static struct mon_event_text *mon_text_read_wait(struct mon_reader_text *rp,
     struct file *file)
 {
 	struct mon_bus *mbus = rp->r.m_bus;
 	DECLARE_WAITQUEUE(waita, current);
+	struct debugfs_cancellation cancellation = {
+		.cancel = mon_text_read_cancel,
+		.cancel_data = rp,
+	};
 	struct mon_event_text *ep;
 
+	debugfs_enter_cancellation(file, &cancellation);
 	add_wait_queue(&rp->wait, &waita);
 	set_current_state(TASK_INTERRUPTIBLE);
 	while ((ep = mon_text_fetch(rp, mbus)) == NULL) {
+		if (READ_ONCE(rp->cancelled)) {
+			ep = ERR_PTR(-ENODEV);
+			break;
+		}
 		if (file->f_flags & O_NONBLOCK) {
-			set_current_state(TASK_RUNNING);
-			remove_wait_queue(&rp->wait, &waita);
-			return ERR_PTR(-EWOULDBLOCK);
+			ep = ERR_PTR(-EWOULDBLOCK);
+			break;
 		}
 		/*
 		 * We do not count nwaiters, because ->release is supposed
@@ -498,13 +519,14 @@ static struct mon_event_text *mon_text_read_wait(struct mon_reader_text *rp,
 		 */
 		schedule();
 		if (signal_pending(current)) {
-			remove_wait_queue(&rp->wait, &waita);
-			return ERR_PTR(-EINTR);
+			ep = ERR_PTR(-EINTR);
+			break;
 		}
 		set_current_state(TASK_INTERRUPTIBLE);
 	}
 	set_current_state(TASK_RUNNING);
 	remove_wait_queue(&rp->wait, &waita);
+	debugfs_leave_cancellation(file, &cancellation);
 	return ep;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

