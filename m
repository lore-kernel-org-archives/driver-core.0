Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437938;
	b=Ln9yiWznKagNPlmB3rUwv++DW13XSpk09n2GQJSdzPVGiGiq7fYZN7Iu81d+AFkwSAVi
	 z/CzJbCFnptzPs3u8tOIu5riKD25Hud9BkFN4QtllFHRTwZ2h7WYWoZEIvGHIwsD0z9y6
	 dNVXXTFu1Mh1BhiiOsFGGTChHLVCNHuOnj2Y/D8sRy9Ug3efF8UfR9UDjc1DRcMRuWcSc
	 65eex2dv9yKkyUS3xCm889QjxVdeGCoFGAuDClx3rOREt55Y4Wi1Atm4QeqDX115OAJyh
	 apwV1CipuM/RgARsGNArZ2lVO9BJCfarH6sxCm6dEbo0JE+uWlUJMLOiTCfuHfwd1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
	b=Rz9/D3NRJb/1fQnEhBJkQYG2/wQIjwuQzqWpTLUNbfsIzYG0EIvAwI+SEtPThgYqbdwR
	 y8QGzaL8gPGMlOn2MKpuw7XOG5AES/nXWU+ODQxKI6HFwzLhKGXsZaXkM6ySxKXIKRaEB
	 bkFO4lizbGJEReF/Ousj8OWtt3eTwlRDNbMtQ3JUyq88hpeVi/IH+kHaSziL8VWPLJmEl
	 rKPQbGP8rOFPHjyZTvEepJnSYCkTu6uuNcVU2LqMaKDrnL6A2QDXBmpDoOlvyv8viIIRy
	 3J23FwUljghTr8Zm54SRZHjomMGKW5a0n479ccMnUMIVVIfQIS5VxNUm/ZdeE5Mcu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJS0cqFO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58948606A32D
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58948606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ8FnBoQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJS0cqFO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp65U660724
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=; b=GQ8FnBoQSckA/oUG
	qwsK6FZyYXAIfuOFRKT4OQLpvWfJ/5YSpkzNDIZlSNHCS5g9TqGkxNxY069wTESq
	+WwsD6kZj2GhOigJAdiJ7cPP6N7Y5pjehNWYeUIOXnsFTUY5QnQz7GPjkx1IFb3e
	/gb1R8eNFqvRwUolGBstkZ1W+DMpzLqa7OVnj0oBomRBxbJ31q6mewPmsYU1DAbW
	/L14tWSsTqT/wj0xFN2vxbw8yMjpPcGi9g1agP2bNCaAH+MWIKjOwQER1zBllHHs
	80leFiNqRIljwjcCBc++i8vyFcgA7LzRLJUXQ6EIfAtdlhXHZrOQ/DcciI5D9cBk
	OuECPw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3jxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:57 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so535856241.1
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 08:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437937; x=1798042737; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
        b=PJS0cqFOL0ZaH17bit6vIc4J1EcvuO68pkll2OnpwNIhzVxGC25sG54nw+stNPZCHw
         dTBjmkAj73T0QN2SLp2Po36X84IDQWgVu0m04Q1pTMHPpxglwlP/PLfFVuAceOUcV5s4
         txtfn8v9vNjf/8yVK/XluTj1FKi63P7N8TMcHcfV7uo3+W+AVC1LqksnTM+6DN90PRoS
         CWEEZDymtemsBp5YXXGgTm0+LqLWhOEUa4SwecwoAiTaQxNDw+JlmoKm832VuBGtYdRd
         BpgWV4DrCVcnX1gDDfLB/Nf3DRQjIFedT/BdoFC+lnBHqBB/M12TeuE/MeUyWm52y9ak
         yijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437937; x=1798042737;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UqRaL5B+JNpem5XvAiDjjPSSLMXwS2dGkyCrhRWybmY=;
        b=RNgaY1JKDV1uOsZBfzHJulTztxC/C5MUr5O/gopV6NciRywpiPzn1JR6wS67zNjGS7
         T5ikDpqkP55ELoZ0uwzNtG8eMoF6TO3qLm6PRfMrhYGsziUqKX60wq48gdtkE2lvx6hg
         udZ6h3ntdrJnWQttTeL5+jNpHqiAcoEa0MG5NOYnbRxit2l+k5+/QsQFnkKgNmdlgJeb
         ChnJmHwx+hnBU0HzuHkqSrhPZo2KqbnkXomPPxgiGJWQAd6o/7ykXeC3PI4opeG+fzs/
         zywMxN+tSesA9Yb4PRw2UrBvz0aGUI9/gluGwm51f8iSc1Kv2vg0/Jtm3XT+ykBe3u7Z
         vQPQ==
X-Forwarded-Encrypted: i=1; AL+hErFmOoodXbTMRaPl8L7m/+0GlY703lShBkrthjuOOjhUaowW5ObMNy34R0ZhZZJzabzcsq/e12ou7tTP3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHk00oWESPgBk5Y8BIWcmmzjCko88CSKmO/5OvrWO8Y0xZyv5Dl
	SB4rlZ7JldRPNKi5DiQTELVWYvyx33caHm8b5mU/H+Jk2UvPYF3vNgzrMaUNy+CsKHpgKM/ANqa
	a6B+UqZZznnRh1zlpngeWbjS17mZ2QzMYKT0wOFaPoTQ4DW2MFv3CZ1StqcGU3BSiXQ==
X-Gm-Gg: AZFdTZeWfXvpI8Pjq0BBFH7vzOn9p2HRij1fgE+HOjPhHs+XQAMmYMv2CsBSf9/fFGl
	khlOpl9YYL+cd60kJGWSMh8ZUqPXtOFg2huV+EpxCdl9LNs741BNHZ13viNcgLEdflN4e+nUS/Q
	1zOfwNmkSRr9JYPnBOaOQXLiim4c+5wwPPgI1HoJpojWavfECF06EbsnbMPBL3Wxx4qSUtV4eBQ
	tAPicQvuDdP7ZHAm8hRj/+fQV+yZj1EpsR+xkP3SwljnhEZ4oN1L6cVoVV8QcwDzhtlHy1lyZwL
	rxSbN/e+0MIdNiR/yqcSKnSH2JPSX9dVGCqskJJNDiZRKfwcZaVyjm3m4BKrOYgnJC4mE4NGOTN
	vzJtr7imftCemKUN9zh+vhFUY4I3ZHOYMln2P80XPzVXk1dqR8ADMJvgJA16s3ieJQnaxhgvGLt
	Hio0HuvMSar/Gb8QvU8/8DGPsVftg/SqVh0BvQsITdzG2BHxNlmSY5XUAFOY0zFudHszq9DBsGk
	A==
X-Received: by 2002:a05:6102:15a4:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7dbd257e6f6mr1249370137.16.1797437936741;
        Wed, 16 Dec 2026 08:18:56 -0800 (PST)
X-Received: by 2002:a05:6102:15a4:b0:7db:177e:8279 with SMTP id ada2fe7eead31-7dbd257e6f6mr1249349137.16.1797437936067;
        Wed, 16 Dec 2026 08:18:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:46 +0100
Subject: [PATCH RFC v2 1/4] mm/slab: provide a krealloc() variant that
 doesn't free the old object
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
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-1-a0d88554d3ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3900;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qIpAw9TcUW+3etIcV66zJMNXdPAtRo7M20MUXtaaVik=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGsiueyiP1R1rUOa0iQ/1lJBxHshU3PjvVsKzaVtcNJl08AIr
 4kCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrIrnsAAoJEAWdLsv/NoTD49QP/0Rq
 dHHLicotu+X21+SqdpxBiUiuhL4YIGGdKkMz2B3rMje/HJyhLeBYaQENUKCrAm60s+uiMtFGO1R
 FHS0EXQ+BZ7RIdjHfWyrjjU8gG9HO/B4e9NAJQm+2TN1/AO7+gQZpTzIoZs0tXohP5n4ZZvfAZT
 eR0cXrg9ZqzrUN49JYZWMRlVcdTkEg8vp+JT0ZdKUgDC0vXrAS2FJtAPZHPpGUy5X1d61amJBAu
 pXi8g0B66Dc8jDUmOv+MFZZ+sZF39jPzr2sX5+snRHbzcWrqX6KeBUfhP/8kZXM6r8bkyVfYi6C
 Tay/3VzcttS/VifU94Qcl2ww94vLsnKHjWJiZoMXHj8UdoDv+3DYUFXbus72D8D3WTX+yUk9QPG
 7VQS2FWtPlmytDmBtmTPm+rwEva+LA4sJpw0ysPqG69ibgruHI11xDUkxhkci9Ou22RFoDxY+o+
 nRHdOq/1Chk5FxK0lGOXH4Iqj+nYxwyXYLnjmskvi+q2j7/m+rrJvu4H4IA8KX9clImI8RPTWuF
 B+HAqVTXDVftZjzuMD6qivSgsHKaX7dBNdQaO9NThzL8lhBZUwNjKCxwX0IduVuj59x30MdOIJU
 2/wpB34UEJ8AGPQ8wGjNt0jKfcoP96q4ueYNUfCDDqBHwNUORnz7vXYF9EXecYhu3QojOGxYDjE
 Uv7B4
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22b9f1 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=KgPjOkLxddvCJDb3lZwA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: wgaVNsDE6tESraEonqtfx-9LaS89gxjb
X-Proofpoint-GUID: wgaVNsDE6tESraEonqtfx-9LaS89gxjb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX4vpI/q0hRtoC
 NdQu1zpnK0O04EJeOP0dbNPvIQmIkpNfrpYJ40ixqlo2Gt9obkeyktRQaWwD4AgTx+UVTh+n0Ea
 BjL6/kKffdNdffedNiL7NNNIaVec6sA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX03LPIf48cbce
 CIwvBs5q1eISxaTg/YAZMPBUIkwFNsA3ADHrJSFKyRhSUqeSeynLMa0vLtH2jWp31VrpXEwM/iI
 0UJknHMazRo4FetGhh5dyC3ODbh+TCOrjjd8CjEpIHAN/PXvJ8dTAgK6ejoLtAPclCHbjapPCmQ
 Zk+Aio8WG2nKuebu+dhTyDfv9B8weUCJ4iA/JYiC5XpzOO4gnjIIwVEAd7miteEoguljvBcJ18k
 7VUwQntAnVuRLMrPfcPPpsaqv25eSTYRSIgmEqC8/QlNCQWv27vkbVMztHKwceeRW9Xv46Beqmb
 wZTcn9rIv1+tQkdk3vssbdDSKQATL55ng+E0+cUN8u06md5UOW1a3NXQFa4Pdbe1gseSXm6gJ5q
 4m08G9h+uFmOGbqsgg8XPljKfde04u/CL68pcZu/2qNNGAIF9zeZPG1rUKwGpEN+qe9xIzndlaE
 rX/tkM0vp4MBeOd6u2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064

devm_krealloc() embeds the devres list node in the same allocation as the
payload. If krealloc() moves the object, it frees the old one while it's
still linked into the device's devres list, so devres can't use it and
open-codes the reallocation instead, getting __GFP_ZERO, KASAN and
slub_debug handling wrong.

Expose __do_krealloc() as __krealloc_node_track_caller() which returns
the new object without freeing the old one, leaving that to the caller,
and pass the caller address explicitly so that allocations are attributed
correctly.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/slab.h |  8 ++++++++
 mm/slub.c            | 20 +++++++++++++++++---
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index ad645967a3eea2121ef462a73de16fc45a9de1ca..bf8255ff1991ec33bf9e523ccff62518922da9a5 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -587,6 +587,14 @@ void *krealloc_node_align(const void *p, size_t new_size, unsigned long align, g
 #define krealloc_node_align(p, new_size, align, flags, nid) \
 	alloc_hooks(krealloc_node_align_noprof(p, PASS_TOKEN_PARAMS(new_size, __kmalloc_token(new_size)), align, flags, nid))
 #define krealloc_node(_o, _s, _f, _n)	krealloc_node_align(_o, _s, 1, _f, _n)
+
+void * __must_check __krealloc_node_track_caller_noprof(const void *p,
+				DECL_TOKEN_PARAMS(new_size, token), gfp_t flags,
+				int nid, unsigned long caller) __realloc_size(2);
+#define __krealloc_node_track_caller(_p, _size, _flags, _node)		\
+	alloc_hooks(__krealloc_node_track_caller_noprof(_p,		\
+		PASS_TOKEN_PARAMS(_size, __kmalloc_token(_size)),	\
+		_flags, _node, _RET_IP_))
 #define krealloc(...)			krealloc_node(__VA_ARGS__, NUMA_NO_NODE)
 
 void kfree(const void *objp);
diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8d172fc914ee43841752113959940cd899..3cb720e1b312bcef380ec345929a30a4a97dc78f 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7064,7 +7064,8 @@ void kfree_nolock(const void *object)
 EXPORT_SYMBOL_GPL(kfree_nolock);
 
 static __always_inline __realloc_size(2) void *
-__do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags, int nid, kmalloc_token_t token)
+__do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
+	      int nid, kmalloc_token_t token, unsigned long caller)
 {
 	void *ret;
 	size_t ks = 0;
@@ -7136,7 +7137,8 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	return (void *)p;
 
 alloc_new:
-	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
+	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token),
+						 flags, nid, caller);
 	if (ret && p) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
@@ -7157,7 +7159,7 @@ void *krealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(new_size, toke
 		return ZERO_SIZE_PTR;
 	}
 
-	ret = __do_krealloc(p, new_size, align, flags, nid, PASS_TOKEN_PARAM(token));
+	ret = __do_krealloc(p, new_size, align, flags, nid, PASS_TOKEN_PARAM(token), _RET_IP_);
 	if (ret && kasan_reset_tag(p) != kasan_reset_tag(ret))
 		kfree(p);
 
@@ -7165,6 +7167,18 @@ void *krealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(new_size, toke
 }
 EXPORT_SYMBOL(krealloc_node_align_noprof);
 
+void *__krealloc_node_track_caller_noprof(const void *p,
+					  DECL_TOKEN_PARAMS(new_size, token),
+					  gfp_t flags, int nid,
+					  unsigned long caller)
+{
+	if (WARN_ON_ONCE(!new_size))
+		return NULL;
+
+	return __do_krealloc(p, new_size, 1, flags, nid,
+			     PASS_TOKEN_PARAM(token), caller);
+}
+
 static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 {
 	/*

-- 
2.47.3

