Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437937;
	b=mqvXJrQ27RJEQajB6QPT0A4MuuP78ZuGLpvtSeUebxFnorq7wBhz4wIVadyOUl+rLiz7
	 f2d/YYi163GRSmW4OMu21TVAKL22ePsNJOT1QJ4hIZB26Wp/fSHJQSZAS9j0dvXWCy67u
	 EvVYQqoX/NmBJZBB5GMWwwnHk2dxuNshk50S/UjJ9iIPIUp4fRK0mJjdjK3lUs12Z07l/
	 irI0ebP+T6LZdNhc8Ee283OA3Cd9O9ygEnsmQTgzijYFytWtPCkxwpGGHAMmDh6qUjKla
	 1e2iLm25VhUMmeGzD4hGzg+l8Zxku1ztGyfkAjdZtX3LIvGCxMJHaP04iCa3eoExG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
	b=h+BVvxzlZtV6SNehPP7Bb/f8CdN4FM15yI3E5huXiVgxRnL3BVuzrFpGG83r5FH6za/Z
	 By7X3VZr2Ge8JJSjuNz+hHbdEqLw27lyUNaDid9///huZAcdnmZbRyDFjHE580j7HaFzt
	 8MyywpP/MH2ltXiLZc81/ToA1YvGep6I32ixYd2BVPb71ZdyAc4OZ6Xd2/+eRnlr0NbUq
	 SGZRao1Wr9Rbqttk4T48J0BLCNp5OaxcZ3efb8TbyK7V5ZfDW7woBAdfQpsSOac50zpNT
	 Gqy9k2DgeHMmoMwGQlSZjkodGEo5/7jQ8QjwFGbfNmElsVMfsgIgr4vbS83D3vPCuAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Mphn/xz0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B905D606A322
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B905D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UYRGzm4W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mphn/xz0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpooo1467474
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=kyw5IBwVpU2ZtFyGzJEcAG
	iBBzcqZBzERuU3qzfJ+qc=; b=UYRGzm4W1ro+P/JqsLrx+iaN4d5JgdOrN2XyQ3
	vIRGaPN7VFn48nMr+xN4CxccSoCEu59atjSl8nm61XwS1qM4kHQ7NjSCBWvQqqgx
	glev9M6wE26usCTV8zooV0BL/xZFZ/aujRhj92z24kzU6TzipxFUbPA7gFyck0l6
	RRWVML58LWgCTQ3HTUug7+f6UoUZZK2Zv0A56zKk9/meZ3Bbvdir3U47ILz3clEx
	cHTF058T8XKxV4DmTvBDqKgJpAi+HWSsXRhsIU3jDxfn93iRRE6nSw9kwm1RRaTU
	IlGFfcaMTkMKa4T4/dNedhVRm8nXxkGcokx5zyK2kA/8n0UQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1tqqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f02370d352so813064e0c.2
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437935; x=1798042735; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
        b=Mphn/xz0WPZoh0IamW5mtY2Ym99bTf9MJUpQvM1adODurjf8UrEdXYJ6dxCcHcpGwb
         UOIowj5PE9g7/2tJrc54m6/ncu5rvoOeNi2kN90gi3ekCQoXv7KhvBzb2BG5aElinb6e
         bJOsdzAXoqCJ01XN22bQnw48phLFA4pu4/i5jzYIhRw6UjpiOOy3kpLu/FwoWdQEh+vo
         PlprBtaH/JlP+87wPJJk//0mHYSlb2fb+cXrC8iuZdsdzsTvxuGfuvfXkycUnN+C4sUw
         GukoyIiXqL1YiUlOK5ZOw+NND1OSk1fguccJBgkyZUqyhyetNTOicP+uZnnNN4NEIRi8
         1GZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437935; x=1798042735;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kyw5IBwVpU2ZtFyGzJEcAGiBBzcqZBzERuU3qzfJ+qc=;
        b=hOdod42As8wO0dISEQVFXZxXbziSkGtNNefkXfDcA7vJWQgab5PKBMomUhDvMhnuGV
         GIhkg7dUOHxgan728xWRVvfnDpT39mMOR+WjjN1gNUr8EiUxlozZU3ahMkIQGmLOE9PN
         rH/5TsYnwK7FRbhCYLXhlli5Swe+0xyxqf47oJ9MUZn2tJ6rUF0PU1py5ciLP8Nb196q
         fGeQ5KJ+zGMMdMMTKW7bW3U28WFMj6INqvBT6cIJotjmDEFYz58NtLeUO46NQGYO8RtO
         t/NGMARCIfEjiQWXxVLg9mBS86byqHWZeyNK6836DYB4i3Eml1xDFRFG3qzeNiS4TirL
         vtGg==
X-Forwarded-Encrypted: i=1; AL+hErGZI8nmyf2+CwBrInz9330tHg/lRzmVVoFmbJ+K+aoaVhuk3BKYOxxqaUmMjbD+JqjWi10CjaH/VK9gSg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGuVMkwXkGNo9x1z+4kpr6TrOJ1xpf+MkqOmrGatEa8T9/iuVk+
	w8NjztJI8Pg9HDp0m3xW/MdLSJs48MAJTaQtub8fnYB71GfMhDeJhAGl31JKOLdi7deLYfM9yrf
	dMjPHwuasCJXRZl74VBmwixyKJQ1f02mvK3NKxTTZ5o0F625gskLvrDJwVPAHxt4aOQ==
X-Gm-Gg: AZFdTZc4QKg65TpaKBCW2bxSmBSGpg7AfFbFybcAKH9xDkSNuMEQYehMcWr7pfO2VOn
	ooozHAEZ/LMBCP1uUQNprHToa1EzZ6U9OMT47UThLtPLtx9xeeYf1njC9w1GLEC+rGSiiAwSmmc
	rCjWZGBGV7f2uiUrIcrTGPe4QxVYQZZGobsDPYzjDbwj/wuStEZBF80c13lTNUKkdgD8E+ZclkK
	Y9lcp9TAXmp71/MO4hlC80EHTftvDaJm3jCTFdobFlO9lMw/BXdFlLPOtX4obQc9XcTT2fzGqhc
	8dDljREYdMQIafkqtQVIIiqUFCR0KtvHjY1J5Nt5Ds9HbJ6Q9xL/RdcdUtHuAQoB72jLmAVcvX6
	6Y8gHHX2fUx9j0pAF8xQSSz8h/oOUdAnhCoBP++/FutdmGKK054YRC55ORg6qucbgNxg2z75YDl
	SrGR9srDZVM+mVQR//3VmmPfmwe+HUd0W/UJcSkIYBr5o8Z/PhRiB+bUHz0FwHE1AklIVJD0KT8
	Q==
X-Received: by 2002:a05:6122:d27:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f1ab6c01d5mr1909904e0c.17.1797437934784;
        Wed, 16 Dec 2026 08:18:54 -0800 (PST)
X-Received: by 2002:a05:6122:d27:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f1ab6c01d5mr1909890e0c.17.1797437934262;
        Wed, 16 Dec 2026 08:18:54 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/4] devres: fix devm_krealloc() by reusing the slab
 krealloc() logic
Date: Wed, 16 Dec 2026 17:18:45 +0100
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOW5ImsC/4WNQQqDMBREryJ/3S8mJRK7Kgg9QLfFRYg/GqrGJ
 m1oK7l7gxfoZuDNMDMbBPKWApyKDTxFG6xbMvBDAXpUy0Bo+8zAK14zXjXYU5zx7klNk9M4mBW
 /5B2SllIZwYU0HHJ59WTsex++wfXSQpfN0Yan85/9LLI9+rcbGTI0QhtRS6WbY392IZSPl5q0m
 +cyC3QppR+EbIZoyAAAAA==
X-Change-ID: 20261209-devm-krealloc-gfp-zero-ec88af5258f2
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2255;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qMeZE2Jd/PGxQbnIIxaTDxjjdaIlxObUCgg168FdVf4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnrcqkC3rKKyDtrxV8jJOh1S8bTT8mD3qZEG
 XlVC66CViyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK56wAKCRAFnS7L/zaE
 w/2/D/41KY8fSpTpB4vN7NFIg8lN7560Lj4XYxBfsvshikfAs/KI6Wsgg2v2t3PKtA3Q81z9t/x
 Am2WH/HV1oF41YA8KIhD8XgzQReqm07EzpL+PjV5ebmQLorp9MNHWQA31ezvlNBFT2HQDx72rpm
 tfcx2pWbgoeaoeGD4SlKZnEYSx40Q4yTKz/xt5Ky3ww+vsK5HMrVx1idNeFRw6Nx7kmmLZeMRrg
 6dqRWd9o7bx82wHSdDWJ/1CZKa+zGeRvFIqut4W5MUGLYecJ2pfNYsfO59cQJPULCCVLfh3rOY4
 eV6X++eGIVbH3icro7WDAAPBiUHHIcnQH9e63q/WpTjfEvKMr+MPreqT3LEMleLH1s8JsttIUUW
 trFapdeAfCu1zw/GUESKxFJB+iwD3aSAoJ8TQpycSlgZHrGv2S3EJsSJuZDkIU5rxkXnL75Hcol
 FYWm/MNqosaNl9IX4fA3HvDG0SJsvMXBs286D9+EulkANyQVt4u/gPHe1afoGkDggZ2UosSSyyi
 LYH7cWIw7JecU+lr7TRhwyL2GE/vNn50ttR2N6IpjNGeb6j/u3bJAoYX/J900ijr20Xh9StQOZn
 HCAkiLLZnUZ4A67MLRdy4qOMAKMvRzH57KaPQxMm1go9fskVLYbApe9ZGOg6Gdl/2n9aAaorbj3
 h8ftCuYj1cP/J/Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX2tD0MgnHnIid
 CuVXSsaD5goxE5gnc6hFI5hmaGqLftAyyRw46fWCAJpynPkvxbxbOMIpeiizrGTGiM64CeSmelR
 TsG6ssKGofyP0ash2QOctQ/iFz0MtnGjtFww0uSbMfZbQaqroJ34aDAFVZHTvVS+rK9iO/5UP/o
 4HnjExjfet9LkCuyUvxVxWUvLAujxzI7OSZORQ2a7op3PpOYgh3hXOlEwRqK22E1lSmGEawQm+a
 yoxE+G+sNfXDSrVSLK+c8uJz1mpuwcBRK66XbWBPium39OHKkS/wpTaF7OykIhOlh+jndmcGqOq
 PD6AP5PDQquUpLdQey4S3GyaLoP5XBE+KkzKCgbooOVH5wnd3Ni3AAALBkLauy4xNc8AFVonhgB
 6S0tsXIIA2/p6iKdtwOIc1IbfU5ZeNKqbxSqtJPdyFY0lg39pgOpYQtsWvBkuvJR834ySvDz6ew
 PIcbG/QQxo6hQ67snPg==
X-Proofpoint-ORIG-GUID: sLx4jKYUmzrSWl04kdaO_FR0T-4UvKTW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXyotyJHTTrszO
 xBHMlt1Tv00PhrGjG0ftLK1wRktCr2+cfa0wGf7jXH9FsnPIk9/J0FRN+71uVcpNuqhFWIGq2sT
 s8fAU7SnH5y5P9327CFNPzNv3vrrAh4=
X-Proofpoint-GUID: sLx4jKYUmzrSWl04kdaO_FR0T-4UvKTW
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22b9ef cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=i3UO7hq-JeCp77CczxwA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064

When shrinking, or growing within the same kmalloc bucket, devm_krealloc()
returns the old pointer untouched. It doesn't honor __GFP_ZERO and doesn't
update the KASAN and slub_debug bookkeeping. It also calls ksize(), which
unpoisons the whole bucket.

krealloc() got all of this right after several fixes, but devres can't
call it: the devres list node lives in the same allocation as the payload,
and krealloc() frees the old object while it's still on the device's list.

Patch 1 exposes __do_krealloc() as __krealloc_node_track_caller() that
never frees the old object. Patch 2 rebuilds devm_krealloc() using it: if
the chunk moved, swap the devres node and only then free the old chunk.

Remaining two patches add kunit test cases for the above.

I'm sending v2 as RFC as I'm not sure if this is the right approach.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Implement devm_krealloc() on top of the new krealloc() variant that
  doesn't free the old object, so that __GFP_ZERO, KASAN and slub_debug
  are handled the same as in krealloc()
- Stop using ksize() and pass the exact size to the slab allocator
- Verify that the chunk is managed by the device before it's resized in
  place
- Link to v1: https://patch.msgid.link/20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com

---
Bartosz Golaszewski (4):
      mm/slab: provide a krealloc() variant that doesn't free the old object
      devres: use __krealloc_node_track_caller() in devm_krealloc()
      mm/slab: add a kunit test for __krealloc_node_track_caller()
      devres: add kunit tests for devm_krealloc()

 drivers/base/devres.c           |  73 +++++++--------
 drivers/base/test/Makefile      |   1 +
 drivers/base/test/devres-test.c | 199 ++++++++++++++++++++++++++++++++++++++++
 include/linux/slab.h            |   8 ++
 lib/tests/slub_kunit.c          |  75 +++++++++++++++
 mm/slub.c                       |  22 ++++-
 6 files changed, 335 insertions(+), 43 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261209-devm-krealloc-gfp-zero-ec88af5258f2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

