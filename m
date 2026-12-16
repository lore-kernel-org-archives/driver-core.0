Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437943;
	b=TlxN/+miwXmXaDpy/bb7mI/uWoH3TPVYue9xWNx4OWOReFOZadalK1rMLYmhX22lTB87
	 oRhUdk1GtA3Koby9GnmxsTB7EgGXTzKpctcxaGTUWbjA/XHaLciknd5lb03twWiKNHkrU
	 TWrED+S+t5usOgUIl40udIOgzSa0LRKX0bo8zqt+taGoKJPbWgMkaCc00C9jym7GvcRAa
	 GPLM1czmFuVGPVHkBunt89wvrCP1W78R0/yo/3rB+1KztD+nYN7Tt4kGuzVvr1GFBbX66
	 5aYoYfi8LPm4d+/V69NEtE9AyIayvYAaEv3ZJ6CzFhq/JrHxEc4iXdS2Bq9ixYxCSwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
	b=U/tep2QP51yyhTevnwlx/hBPxyPix9la9MPPbP6kOeP1D0Yx30QN35veIbHjdc9o55lt
	 836IKFHlDKdTC6wghYhafzbAC58EqfyT6g3FugXvCX5rIwY96NCzpykSsGyHocFVbXrjN
	 lAcQEABalmQyVk8oRaZXvhzv+3b+Tz5gF55CyTHIhkGO2aU0MyLrd98QSz48iW5jLgtG4
	 zzQo2iYIyjks03GZnoAhbAsMbw/e/sCQaI02GolShci5pEpFLAzfX3PiHtqqpkhUoD5CI
	 JXkJkf8hgl6DI7hEIUXnsJUjt8Rg51/raswz+4CLjYfebA6HA726U5emEcIKQDDfEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kUeEZBCa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517F4606A33B
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517F4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qig8XHQx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kUeEZBCa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpPZE4076788
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:19:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=; b=Qig8XHQx6U9GrGbh
	50dEwxR1ABxzy3uZOxYCsmIfDQPLLhDndyFsvvE/sVzoMqtJolAXernVOfA1ZBCM
	BKurXgInYmRuS0L3vwV+ev/3S4AyoL9vN5B09C+WDGZ56cst1LrQZQiXvvIwuSOF
	Mx5NWMKU+5Mn11jCJ8d9EjhoTfkCo6ltBeiRyeXwoD9/oXeTPNTiKdjWP4IEp8NU
	vLayKY5gWSqUSIAP90RZ5PhK2ubjC0Vzdjc3qPNonb5sdbOpxD0z44774g9gBECu
	li6/6beYeHZfo044u7gXf7IFSjE8rPoQ4OAY+CewdkW5f8VKxi+0lHnNUNOE/4x5
	AoF85w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7uw90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:19:02 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso342695137.2
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 08:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437941; x=1798042741; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
        b=kUeEZBCalB4gNkys4LRfI1eZrXwjfckuRLmmoFKvp6XKsTbebTDfcaqymyqecMCC8d
         BcDHEMLctxA7aR+DqG06Kui3UtNR5FXIlSfwXsNSNXCQptMr/r6jstTjJ+ndZvwYH0HP
         Qwdvwt6ibZ9Xjhup756Di8oem1sTScdawBM0SrqTHkwEZDWVJJ29ZbbpRKa3KtO7lvPf
         ureMvipq9ThR+Ae45T5kJgibrC+gLu3zZB/OH2+81XOpS6c3PjE4EQ7kx9yqGdVS8J1N
         daHD7KurTPSPjX3Waa7UeKvYKZ6KN6goJCacLi7HhCzlzxeVeWz+4OYo9x5qCBl/nN8H
         ro2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437941; x=1798042741;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiUZuV9BLLrFOhJpPPll5N2wCi74ZhgE+8eLKk+Ahew=;
        b=DUXQg1e+T9e5fHt5hqyBLyj3bMsEV2++Uqb4NTmCoh+j0zpDeAE64n6hUfSnOV+c/N
         cLCHWlaV3UBubuL1vyj4xPRSAPdh7vER82bL0QqFI9L7caswIDih408brgr/UqvdwibC
         /dabbbIeqMu9v6H8mnR9APvzqa6VtPeAy0fyV6YTUSW3sC6/xK3/PDYPEm1y7fltdcbS
         G8M3QhIERpnB0gYkQrWuDHs9qrR7/ZVjSrntSJeZ5yfes1op1lIazJeZB8W0Vie9wa6A
         NM/mMLzo9ej/BoGK7R0v8bcN2HaNLJGgMt0JREC4qezwXulrHGIEkud1dmLnbkhBVnr5
         3/Hw==
X-Forwarded-Encrypted: i=1; AL+hErHJae5jS69vh4i71NU5z38PbGnViG8yN72+9tPuT0MWOffjKyfk5nOB/Swlb8v/AZo98xLzKEVyUWEUIg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFX9JSWjOyhS0opjCjvXcQ6pM+PiCppLRh4K+IC2u7Pb50lSsc
	2uJLOFCLsm9Ynh1dN5wwC6SLdtQKBnmCnpjLSQxZZzEuk6Z1nFcu6DiEIC8rDhoYbLlpUiVdrJW
	GPJznWxztlvMurkMikrSoojzMsJb9otTsECdvIzPZEqjwjaz9I9x6uGe9nlbChELxaA==
X-Gm-Gg: AZFdTZfNrsDQFID3ps9xN69u0nVACy3EPqaZ+sWi9mrkh4+6kcJRCncbWwsaKI8d7/H
	yz9c9+Iv6DosLnJjM4hy5wf0KcHX/11FAGfZnsH+kl9QKGITkcAJRoqPe6FuLQmPgR2FVwt3m9F
	W5hrTa1VaOCPRwU6mHOLctwekFu6SbCVlYIPHZ9adkC6RjX1UZfmhl9hTnu95CKwJD9LM2r6B+6
	gIorZOI2D22DydBrDUvFDUeERnZeD9IX51/eg0XhQe0LPY/EIZa9KkD/INKMTLU7FKi+FocZIAa
	XJSXy1YF8hGf5Q1Jw7879wIGqPqWXrqJmRExIQVEZKZ4PlbamvH5mbH7PPtX2URPNC9OaF0Q0QE
	WlKyXx81P5qqJw6DVWkPpgSi7KoS/Jzr3UhYCgw3HxTmGrb7TfC8sfaQCXTrUpDNOUHjP7yTtzh
	Lx6cEfQl8j8eahHUk9BNfFZZSSuQclSv6K+NrYIrcrYQUnyBEUczgzBfyPtpQxhWP0nNwAxghXn
	g==
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1301212137.25.1797437941447;
        Wed, 16 Dec 2026 08:19:01 -0800 (PST)
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1301205137.25.1797437940973;
        Wed, 16 Dec 2026 08:19:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:48 +0100
Subject: [PATCH RFC v2 3/4] mm/slab: add a kunit test for
 __krealloc_node_track_caller()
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
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-3-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Johan Hovold <johan@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
        David Rientjes <rientjes@google.com>,
        Roman Gushchin <roman.gushchin@linux.dev>, driver-core@lists.linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4370;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=EssKlV7F7Za6/Hm23S/IjAHniN0NAEh+jZXp+s788BA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnshMzGTMg8Nl8uLGNjO2vVS6bT/5/RtSvva
 uGODU/6e0eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 w7w6D/9ClQTMkpQM7O54LMMkDlTJya6SOjqSW90GvoPSjEz+IDfrHaxV740zIbx5KIu58KrulFk
 s3WgVUPqCNdVr2G+01vZNIcVvX7vNT+HJJQwdnlSlWAt7Wl3GTMymMS7uXqPuw+be3TTruH1lPI
 7XxNrwiu3o7Qlr5H6t9XXHKp4HoZQTcpBYkR1z0pe53b/WNmIYGhV9QSsgM9hA0+v8qqfxa4fQO
 BW0JcnrKTPbIUwufnltBrXhTpU8S820FxeGYSp804mjLTf89x/T8fcl4Rjn9NnZo38mRbjHUlG3
 qvXWbejITc6XtlV9Xu/4i+xgob9OHMJ4ACiRyzkp/TL6wLNv1y5QsM0qSldxsNtE/5N2yuo4olh
 m7X+wIPoN22CeuPrzlTBmTs57qU1yA20jShRxeCmsmemgGdMkP/kDfz771dvdtNzREl+ppzf538
 4BZgUmzf8aBylZ8I/fIw113Y/qqQs1UpC2XKbSva0ZhA1Md8qHHfY8SWBuym8DLHK/ohzgEftmo
 wnPCiJ9wx+2YkOoI8VpURBT2Nwgf8Tr3TJ+RVKxOEyQO0KAVyl9rhUjyWDTxz1dnpYYYrFf86FB
 +aK7U8srBnBnA30dxQdTaugS2g2lLY7+cM5pnmV8YBypYLK9pd8WR5lhzYwvlbuka9EOHacsx7+
 mWxTOulPvRnezFQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXzrKpiKpPqafA
 IYkuH2CHglhU3QDQZ239w81quE1x0VhlXL0EkTe3HoVqJ5RR/SpQFz0dS2BZ5Da3STzFjSgSOn5
 P/v7JXq5vHw1X03CFcfl6/5B9vOi+snrC3aAd/ans1+5y+MbQbUIFjMsWA4POdUnD39H02TBSFm
 d7Gcd33xqH7Q5KMAcCr8bFILKpxovBmJlCu6OiD+4hTnJYKE/oLtXkgV3QwgnpEQIrAZa+o1wQm
 nfOEHP31M+dMnNCn8pC2gm6/UhaOin1ORAJ+un3mqTi/Ef67br7v7NIgZlBLJj5v/eiPmdd69B9
 vTrYQFlR0hJ1fPr2qGXBwLy8+99bbj2NoESdK3zTwWDdDXVYixzTvNhtVPvJZa9Uun8IEewI7Sf
 Vx0cMZQmracXj9thmZOLgqGMtRSz4szL74yfgC3i12y3PbVZ93zNVp0RXD0J5cVeMv6rdcrQ8Yv
 rxy/68mLUdxLKf1Sexg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22b9f6 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=LlLb6eOFeSOHNm_2BWUA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX+fIM9LhYzcRY
 qwv0BjLUv9KLqnM+RThUm5Nl6UARFA8YDrRRxcr6kV1r0L/7VEKVS97fnjgWaySgprRfrzSbqQj
 WHR5c7zyj9emlOCz7joh+cun7KgrQSw=
X-Proofpoint-ORIG-GUID: VG-aFX6L2DAxELK2dXCbsR7Iv0RtK_Id
X-Proofpoint-GUID: VG-aFX6L2DAxELK2dXCbsR7Iv0RtK_Id
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064

Export __krealloc_node_track_caller() (for kunit only) and test the
in-place and moving cases, checking that the old object is still
allocated and intact after the move.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 lib/tests/slub_kunit.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++
 mm/slub.c              |  2 ++
 2 files changed, 77 insertions(+)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4cc603854b48f28b885bac25a86b09..c0464fbf33f33e7df4d2b688e368fb784d1de614 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -324,6 +324,79 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_krealloc_track_caller_no_free(struct kunit *test)
+{
+	u8 *p, *q;
+	int i;
+	struct kmem_cache *s = test_kmem_cache_create("TestSlub_krealloc_nofree", 64,
+				SLAB_KMALLOC|SLAB_STORE_USER|SLAB_RED_ZONE|
+				SLAB_POISON|SLAB_CONSISTENCY_CHECKS);
+
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 48));
+	memset(p, 0xff, 48);
+
+	kasan_disable_current();
+	OPTIMIZER_HIDE_VAR(p);
+
+	/* Shrink: must be done in place, same rules as krealloc(). */
+	q = __krealloc_node_track_caller(p, 40, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+	for (i = 0; i < 40; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 40; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	/* Grow within the same 64B kmalloc object: also done in place. */
+	q = __krealloc_node_track_caller(p, 56, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_EXPECT_PTR_EQ(test, q, p);
+	for (i = 40; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+	for (i = 56; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	memset(p, 0xff, 56);
+
+	/* Grow into a bigger 128B object: the object must be moved... */
+	q = __krealloc_node_track_caller(p, 112, GFP_KERNEL | __GFP_ZERO,
+					 NUMA_NO_NODE);
+	KUNIT_ASSERT_NOT_NULL(test, q);
+	KUNIT_EXPECT_PTR_NE(test, q, p);
+	for (i = 0; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0xff);
+	for (i = 56; i < 112; i++)
+		KUNIT_EXPECT_EQ(test, q[i], 0);
+
+	/*
+	 * ... but the old one must still be allocated and left untouched (it
+	 * would have been poisoned if it had been freed).
+	 */
+	for (i = 0; i < 56; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0xff);
+	for (i = 56; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], SLUB_RED_ACTIVE);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	/*
+	 * Freeing the old object is the caller's job. If it's already been
+	 * freed, the consistency checks would report a double free.
+	 */
+	kfree(p);
+	kfree(q);
+
+	validate_slab_cache(s);
+	KUNIT_EXPECT_EQ(test, 0, slab_errors);
+
+	kasan_enable_current();
+	kmem_cache_destroy(s);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +590,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_krealloc_track_caller_no_free),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -535,3 +609,4 @@ kunit_test_suite(test_suite);
 
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
diff --git a/mm/slub.c b/mm/slub.c
index 3cb720e1b312bcef380ec345929a30a4a97dc78f..cccb768f986634f36c4be2f5f10bd2628ffa35a0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -38,6 +38,7 @@
 #include <linux/memory.h>
 #include <linux/math64.h>
 #include <linux/fault-inject.h>
+#include <kunit/visibility.h>
 #include <linux/kmemleak.h>
 #include <linux/stacktrace.h>
 #include <linux/prefetch.h>
@@ -7178,6 +7179,7 @@ void *__krealloc_node_track_caller_noprof(const void *p,
 	return __do_krealloc(p, new_size, 1, flags, nid,
 			     PASS_TOKEN_PARAM(token), caller);
 }
+EXPORT_SYMBOL_IF_KUNIT(__krealloc_node_track_caller_noprof);
 
 static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 {

-- 
2.47.3

