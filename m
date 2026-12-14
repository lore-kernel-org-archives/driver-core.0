Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260278;
	b=VfkMeoX9rQmQM2yg2o9ztLdSGW96pQ85EjbaNq+wSEZ2fOBOTg9xTlGoS1aupJScxlC3
	 f1RxaB4vTAhgqCfVvwYC/H3eVgIgATE91PcmzKjVpoqJhojtLWDF6fGelt1gGwTnIOA+j
	 do25M8PkBaho0uunZisambnCxkProBA5wn0vi13grgPLFc5fEcnQSzWjPzhyOdk+xLbUU
	 UdyxHSsYJrgzHNTjSsthr6+zWF6eSbZRCnHyAeBJmNBlhO1q65xPClzncsvO3MYKMs6hy
	 B7gqf4uAsD5xqOBhCe6VgIZ/XzAyOWf/cduJPW8XgIYyWn3LHjenaS8ND7ECMye1i7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
	b=aDsoHnU2w2qrEeoeMxLX1VFZbYJ02YcScB+GLymPefDLr3XZkmfSL7ltA6B6ucrNL1iW
	 UOP31i0t0ZFtgDpDbjwLACfgYbE3PvhHxVzb4BR5+Q+zhIzWIkP/0YQ42fi5nc7Uieq8X
	 O/mcfI4U5PAZPFnscEyiJVsZTxMjZW7juV53PAbP0LORLTj5jXGvYQ7ktzis9ew7Lzyj7
	 TDBm0OZa+iWTjnPfAJVLwUqEPlE1bmTXqS7G3xWHvvUXu216jJjW3KTssFxCB10SHpqcu
	 zMyvJbLug+VCn+FioUI1IgxjHi+OQvrYBgUbjPKLXYFNHmnZy6s6JSbg64L9GM0lUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ebH7X/C6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEnnWDO7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4CB606A329
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ebH7X/C6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEnnWDO7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk4Ze1132433
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=; b=ebH7X/C6LPTqJ0v1
	CCW4lBw8PGPsfodWvssI/UuL7nXIn4ep+WWMDDddo1qZvVxZXP6dd5wwYY/1fjTF
	/2ctYmudPmSFwmKYRz9UoFAfurJmuO2ZKQ83/IDEukXW9TMW1eDiOp7tAAKJ6CAZ
	031Vj/p56uVqZHnYMh6xwwao5qr0VdVxfHsD78h34AWWsttwknzk/PGelc/lqZ/a
	6nIBoSH0432QIZOHXkdJxZs3Fops/d5C+q2V8V8yotG2gXFwNUTgduCTYeS0XeZI
	at1I5HQCg6Eq0kxQUY/kvVT0j9qmh0yM+qz6sLKevXSlGu+5vwiRE7eH2okgUFbX
	Q3ljFQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphcts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:57:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so3681821a91.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260276; x=1797865076; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=OEnnWDO7dEh4c4H/rT1zF9jkQV75EjN9P9BeRBDo9N8oQh+o/x6bDvFU+DvYj3qVB0
         BomPWR3Rnvu7YAKZbb4PXO9jiGp8GKe1MBWnxkjGwUwfiEDL2G12V3ZtRi8ykfcTMC9W
         fdH3CkLnLtWg9YKs9yQoKt5fV4cO1+tagIIabWzXiMN81bY1sLQ9uue85Yz0hfQd6P/s
         WXNkOdATRwpTMac/QDhk1lWxEXbt46D62A7H0wqDp3E5gMQbwv1u/JWXuD2dl/qUCSS+
         JshCvX/q8aRTN0ONuPVLRXVOP1hzdUcOcZNlQR+uB4c0E6XqT2mINF2/vzUML7KTWh/9
         iH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260276; x=1797865076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/p54A/2e4hZFHcid+4VCDQ25Z8tHYviReY8MS3Eaow=;
        b=ZurMc+Yavrr31TQxNRFU5/TFPT7Io4bB8wdlcAbs5tPYuu/p3oKAp+kBqfhJ7F7stH
         kyfu9ri7/jWRUjqBqqVU86AoK6HIYlKzqkvEVDd0JnGUYMX7vL/6Jd26D0gEo4h/+xOm
         zSeqnTGrGm11vyjTXzSrLi2s9F1TeMql7ffbpDR7httnqKxv7R6mE3fckKceJjyqYjeH
         NDw4RNd0YluHpWRz757tefZH145QAM+6bkpAXnthhB8pF+eN1emxSCtqw5FjJgAHYfLC
         vx+eTcp0ntQqK6o1IpJFNPfpLCHZ8jSj2KErPfmVGICckTpCwVLR1FHwhZh+tSCCZfKM
         yhMQ==
X-Forwarded-Encrypted: i=1; AL+hErHTwP7ueeUOo9SzTvyCsZXsQ4nZAgXwsTmt8Ecj+Zwafbd7SDc+QNwqVeDJxLp1IB2Qb5WRnd4sP3XkxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAztPRZ8d/Dz/C7fbFycjqudm0hWfMp0OblFSfQuOCpaTmN7sn
	CunZgNlmOigOyx9xMjTle2GHkTJtu+ZrgmierYQ8DFHYW3zMvg7Ud7Az4G51qLFoivr8MzTGfoi
	sebCGbwOwe5nFzJvibhvhBsX3mVgyjJnEJspu9oJ5iy+nD+55j9mNZWp/nzdvdOmr9g==
X-Gm-Gg: AZFdTZdQDJlw2kd6xtHYHR1BxRpClJY7DVDEpSI5J+fTx/w2JuvD+RjgR1UwMMZVp/W
	gvDbEeQe4/NmBxp/WsfAnA9RWkuuNOOKsQsOhRX8Gv1We63YP3AOjl4T4tVBNYDbA/4bHwXSQQ4
	ANtJJUrt1zZf1EvEZ62sjOZLpmHTv1xCncRPDcOYKmlvLcwwTk8GFxMIU8kBhZ2Cf6yc8x/36fD
	aSH4mZfyL82VMAQ4m3U0GK5+OO6rnQ34UC5eOJhRJlW3DM3W3d3ksTk8+rvrHlqUJtb1j5cvj41
	QroxIE/nHzI7B8J+DOoxniBx4JZu6pCcEVI9KcIwQuDPmHacSLobVNpVOggzJi96lfg3S/+UBe6
	kW7c5XjwZcnXSR7IGzduNNn/ViWcZyyNaxzpY+wsLtGKvCTMbMv4RmqFwQ7ZVkSFkuHh+qvF1pl
	mDbaxbKJFV4PpJFxl1mXUAW9cMqFkwiKvE
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478194a91.19.1797260275756;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4478144a91.19.1797260275106;
        Mon, 14 Dec 2026 06:57:55 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:54 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:30 +0800
Subject: [PATCH v6 2/6] cacheinfo: Expose the code to generate a cache-id
 from a device_node
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-2-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260233; l=2378;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=cuphFizeBCUAPOmTA5mjgloZDLbPkPyZqyfKN0YBZdI=;
 b=qvXn/BMx2UKVrQWhfXVHeVK0438RHCXj1hSqTNBQmPoL1NSOuHbz+uS+4tqhzi2HEeq030u0Q
 lynF3vV51oRAG4Ez4Kwzfom1F8ncxJiAVgY0WogqXy+9zp/ydNRMS5e
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2bGIDNbczkom
 Rp1yadME1f49hfqVIMDicS0uix4iYAQdoWk736vCc0doAGvLcusIs1FPbtRQGGFoH0kGQHuYgMp
 QhbKG5ibZ107GHxY86Sek1C0CvbpW/KlNJqmKA+CbsCCtAUPwvFzVjKAUiyiIyHcC+dj5oop/0x
 InNy5H8/PESx7X5645tRsY/HR//k5/Bkw5Td9Ubi43E5zFsYs6PaNOVVIZBTTRBvx6AVKkRuPNq
 AT2RtZacyDot05Vc7UaWV6Dyw/32a0Z+FguvkXVxaWHQsKcBNO0xySOfyCpMI2vxeBjQ92wW+1e
 4ndQayJARgQ/aydZYwk1JBe8Aai4OtW9udXoEsDOFla6ygfvwBIzEG5GBdyEx46APWG8R4LVUHQ
 AUJh7UJsbdV9RnNv9vLRxvU//G2uNmY+0284fHQNgcdKbpi1D9oZByTiiqDCLw6jim9jXYlGSm2
 5dh07JD9zmm32+1DT2Q==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2003f4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=NSEGM1D4AEf8_kYA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2UMQdz91M6SPgPM9X00A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: CrELcg8YcebiXQ073Cu77L79FNhyesde
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8Xcu0QbdaMJ9
 oIlcPYKTqIQRdQKSEB+uh9pUaSUOT16KnFCfHYuU9mjlpGiePsD8YgMefmJz46qFCULU3kmCTtG
 FyB4Bw7fXX9n0u8WyYfpM/gJ6KJJBMM=
X-Proofpoint-GUID: CrELcg8YcebiXQ073Cu77L79FNhyesde
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: James Morse <james.morse@arm.com>

The MPAM driver identifies caches by id for use with resctrl. It
needs to know the cache-id when probe-ing, but the value isn't set
in cacheinfo until device_initcall(). Even after device_initcall(),
the cache-id is only available if at least one CPU associated with
the cache is online.

Instead of making the driver wait, expose the code that generates the
cache-id. The parts of the MPAM driver that run early can use this to
set up the resctrl structures before cacheinfo is ready in
device_initcall().

Signed-off-by: James Morse <james.morse@arm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 drivers/base/cacheinfo.c  | 17 ++++++++++++-----
 include/linux/cacheinfo.h |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..a4b10f3a9007 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -243,8 +243,7 @@ static bool match_cache_node(struct device_node *cpu,
 #define arch_compact_of_hwid(_x)	(_x)
 #endif
 
-static void cache_of_set_id(struct cacheinfo *this_leaf,
-			    struct device_node *cache_node)
+u32 cache_of_calculate_id(struct device_node *cache_node)
 {
 	struct device_node *cpu;
 	u32 min_id = ~0;
@@ -255,15 +254,23 @@ static void cache_of_set_id(struct cacheinfo *this_leaf,
 		id = arch_compact_of_hwid(id);
 		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
 			of_node_put(cpu);
-			return;
+			return ~0;
 		}
 
 		if (match_cache_node(cpu, cache_node))
 			min_id = min(min_id, id);
 	}
 
-	if (min_id != ~0) {
-		this_leaf->id = min_id;
+	return min_id;
+}
+
+static void cache_of_set_id(struct cacheinfo *this_leaf,
+			    struct device_node *cache_node)
+{
+	u32 id = cache_of_calculate_id(cache_node);
+
+	if (id != ~0) {
+		this_leaf->id = id;
 		this_leaf->attributes |= CACHE_ID;
 	}
 }
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index 56fa646df0d1..469d490968ac 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -114,6 +114,7 @@ int acpi_get_cache_info(unsigned int cpu,
 #endif
 
 const struct attribute_group *cache_get_priv_group(struct cacheinfo *this_leaf);
+u32 cache_of_calculate_id(struct device_node *np);
 
 /*
  * Get the cacheinfo structure for the cache associated with @cpu at

-- 
2.34.1

