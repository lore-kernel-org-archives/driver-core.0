Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822747;
	b=DuCjoMeeo9doVbhllfHGFW3be0togqSt3gQxSevNcG0PtWSTOdl2HZg3D5vvnxIh+ayZ
	 JzbPe24PFoSlcUn0n0X5JRkI/Nk/llkuMFq8guSkMe87RjgWD1a7NL7BsjCaCb1GJa1Kc
	 6kPaqJcK72eyNl5OPrfVbj3G6ijHO2BfUsn/XMepVHdwUbW1+WasJPsXoFz7jmY3wC6hO
	 1DtoJpIOzcuJtsgeAnVfRbu4wurWU5LprFvzBJgiE5VxpOYumcOXH7z2gG2f/OCaTvHlE
	 EnXpfXcgRf/fv/f/iIKeLnHcI0lO1h2PKMx8sAPH2AOciC3RY5AD2Nv0eGkLAQiITEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
	b=QVJMM33QdocVjpUDZUGT33cUxVHBrBpv5xcsK2OGYEo/R1ijc1C5rpxDiqsziXL2nNlI
	 jCshDedRL7+zBQSOb2yshT6am4mbFKWXeuEmGdp/oVlE55UZjTd27ZHFHtTZ7zzfryL/X
	 NM036okcGQE37rQwgV33uXQInjARw/9BejilcJvoID3vNIVAc/x8sLWBNpTrzw56MLMMw
	 TC6w8Iqbg/YN743HnZMZAGzwC9Ho7/XwwwIleknZhTUtDjlmlqp8sufjVxWqsq6i4oBDr
	 yLZnRzn02isDw6UF7PgEHvckb39+BYoOyhXCP8+DZruFebjrDh3J7ZVuygtOs2kJUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gkU3VGQh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7FD606A334
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 13:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7FD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gkU3VGQh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASNAS1498698
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 13:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=caFirnzwvm0
	UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=; b=h4Mp5HZH9YpTxez3bVz4AT6OUkX
	N6O1ZhbxxH58oztRZSvw2MPTAq9GVkbXqZ0532R+y5R7t3H8sZk4WrxPci4DEyKq
	svVwCEzk0ZX1WRqxYf7R15KgNR08Qi24z5gKEYodZBYFeo5HOfPqwN3yol0g80sF
	29jSjm6t6vhWvlMj8P7G0980xZjUWAt1usC1kfdeuRaKqMihonpNJTRjBbNnm0jo
	swYQOb/CAdQt0Uz5U4+epaao1XPlPbaDqfRfj6MDMOBjrwSZyn9oKOq2ktQbc1f7
	XVjZtwNThASQufGAzU3b3ShYqg2ptCIlO/NLomwCfcS99VLzjsJd/+z4HmQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1brd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 13:25:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bb7f70b06so31110321cf.0
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 05:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822744; x=1797427544; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=gkU3VGQhH8Fg7C53CJfSjf0JegK/SB55RLsj9d3euDEtV7LU3ZGeWmjBvn7VyyQerL
         D4Dmd46/iTs8FsYMGw0VG6ybob3K2h+hX7daZ9T2A2uO3ZArNFBFQebhVJi8EG9LGWHq
         GckGiXvrmuke4kv+r2wVJRibs1v/rWzsqBw5YprvVOH/xa3w7V+6kdciscmOuAtuMAh8
         3EHAoFLsdNTuQTkDRJBZ1zOxGwsNEoNTZcUZVjrSpBIEgNE9sx8OZa5UZLt90tfakuJl
         RKRHgdQN3XHvM9XYlsAkm2qKY1wE7CaSYuIdoxaQ6JVd/KUqEUlcyqxeSAhhzCXbWU65
         sRGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822744; x=1797427544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=OBLOx5sqpOw6NaHIYTO1mDTy+c5VTYELSqqnVXtJa5cKrwANZhpiKETn+T0Q2AaI0A
         bChHkGEclCL+3iLlUG8mgmYOKQjU8AEJWj83In+4ebVAyAOlQ+tDEXkPlbp1LARNf5ZY
         usMWJ6gn//AoxB3OUdvSNEq12tJjbPqAt+Ub1Pa4qyBodj7WYEcnEdFV8Fr1UG+YyoqY
         T/IcW9ZehdNHHu0mGX1VWz3+pJjlHAF9vESyZqeQ9ZNZbpNrIkkZOmBGzl0l1F775Usg
         CxWj5OvlCpFs68qpQPzHbsAlb/f0BwDazq4w1oyKWqUXp7v/guqhdFrrbOK6iKqOVpfZ
         kjTQ==
X-Forwarded-Encrypted: i=1; AL+hErFf1WthHf5eQDNxuUOs6jE+72lk9XNh6R+YR754Qc81OXlG+TraFkLPnu8/lylD7+EeYmUPKLqO+YmtIA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/dLEpUNJjKevsIv0Q12wdnXz9EuWr8C2B9p2fIvft1sWJy3ctd
	FitV9LgtDvn+syTyZ2LE1YrdK4ARsFia3qJeEcE7Cucjf8qFGSlE8L3w6TslwTfk32hTqELM1Pn
	7AC/AgONtbwmcxRcGzeybZY1qbU6H8KlBkizThM9lBpsnSlfy2pJCtxgTgK9GNEY+zQ==
X-Gm-Gg: AZFdTZfV8FPuMooQDxwZyO7DyRENLl0a7DDcx7Zr3zB4UZh1RfKmfjOkdimnz8vaHay
	+iI+D/4xgJuvwOCzMdy01Ckb9s4TFQ5rKvxb3yBFwGdeUdqFUT6/TY2pOEujYUsCAZuAF/kMcrc
	KcTG2PI5VEq1Sp/0ppVHDEFHt3YcrqOXMuICSEMC7pxS+epBpc41fzIjvxDq/V7HkU1Bj4eTG2Y
	BLQHOGkGoMw0Ugm162e0hwebf34WMTEgvJZUOdMyLcJd9MHlmYfEtgeHTtobdLMph9Q9OZpAgXt
	yxp0/TquOhhc2IzTw1uP7gfCqiDaxh3FQIFhnnfaMtexXY9nqlT0bJTb5LP1xTNVVi545pyiw9A
	XsWku9bQBHxpreJQJx7/fJHE3iASegke+KCoY1mGvVYcuCHw5ZPNYm89bVBz9HAmig7q8ts076i
	acJ9PsXwncgY+fdgPjPa+VO9L65WXSwgA=
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799861cf.26.1796822744449;
        Wed, 09 Dec 2026 05:25:44 -0800 (PST)
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799481cf.26.1796822743851;
        Wed, 09 Dec 2026 05:25:43 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup
Date: Wed,  9 Dec 2026 14:25:24 +0100
Message-ID: <20261209132530.168320-2-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ZoB-ZF_XGAKO9WJ2yP8F9gN0b6Q_rZu8
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1956d9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=a0YK67629HgDkHqZEj8A:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8otgoWK63qFj
 HcVSpMTEqFMUp0wG6XeQCNmZi5eJH+I+qdUjv+k7mWudN9cPAFXiG5ybKPyEw160XStOXZ0nonF
 Ke1Or2QYYtXGy96S64XSa6P/lyKFIIhqJjE+nBh8giPgLvPCGOj8/wwzqEy4MvuU/LAdxbZfuEM
 Vilo1cfo+7M7w4iGTaq74o+uNRdv2xny/ax3NMxOov6+ro5TsRNjzETMTER6bwWk0GlyQH0fYzn
 L0bhfqjo91ULrTMff8v/LbHKkkKgn7sprT8JLMinxt8temrRSoFpXgA0a5wlPJICnYaSIZ0phX4
 pXT+i+GtH0DBftJ4TuhXgRupNENRDpW0hiyESJ03B53KNFwuk3HrhbmRw+BL5bwzqNWhPXY8MGs
 FvszIwN59K6VcJAI1VBQkFqAdd0oJmnRn8GrVs5NWvaeOVkRwT0//5hO+4yfAkXUUbLMVB1gyPX
 LX7AZnAssrKBurGAIwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX6MDAClFpL8fq
 pWexrbzg9NSPzDqsFe+pmyTM+vpfdFLQNN8i0gCZMRdWWaPoWSdFln/iU5xUtortHiT4np5+G/0
 cQI4jOT9X7EzRiumrm8PMhcrofDGuL0=
X-Proofpoint-GUID: ZoB-ZF_XGAKO9WJ2yP8F9gN0b6Q_rZu8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

The device_links_flush_sync_list() operates on the transient sync_list and
without holding the device_links_lock. In parallel, it's perfectly possible
that device_links_driver_cleanup() unlinks a device from the transient
sync_list, while the flusher may be iterating over it, because the
dev->links.defer_sync node is being used for both the deferred_sync list
and the transient sync_list.

In this scenario, the flusher would typically fail to drop the reference to
the device that was bumped earlier by __device_links_queue_sync_state().
More importantly, if the unlinked device happens to be the entry that the
flusher has already cached as the next one, the transient list would become
corrupted, leading to even worse problems.

Let's fix this by removing a device only if it's on the deferred_sync list
in device_links_driver_cleanup().

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..ff64fa20b693 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1565,6 +1565,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1587,7 +1588,17 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	/*
+	 * If the device is on a transient sync_list leave it there to be
+	 * processed later on, but delete it from the deferred_sync list.
+	 */
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
-- 
2.43.0

