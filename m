Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260339;
	b=IqfG5Ye39+eplpzTTXSURsYeCun48L2jYwMUtoWL+m//XPp/My7nSgnFMMBKtgSfnnI9
	 DycI1WQB3h5ymZRZqT8GfKsyeSbSRL/r+I9RXMH1W9OWorsPUm7jI+8ZOdFnDXusiv/6P
	 jmOWdr8tlMA/pbA/sPgXH0aVxk2bJvrxeteVfb2Vfl74nEbYR9fQy13q/UldYY7AEqVEk
	 Vo8wEmM294E0vya2F83smLKkyCRjc+fFRchptdNlxX+3xruttVxIt//mU5XAjbKNDaoCf
	 kHr+VCACh3UZUd9kBYr8BsdNxXRuAqqXNK+RfRKfewDIy3mVrj1mOpGi4mfQmb+rc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
	b=Fu5+SaMa7xz4AD91klRPnk0oyJ5yWjqtt9hsCfPmZDfJA3jyrrjN3csaGkm8H51DEhBn
	 nyxEK46MY0BG5AfjZKOWz1MZGvD8+Xz/XjVBUM31pp03cLpNxwamCzB1T8UHbdiIt0J8X
	 0m1XcgYrU8DNGfRNQr4LnX/WIht++65Gr8EgcmbzD8UVDvJuv9ffnHvqGzDdEL6kBJ1PA
	 5w7SIuk9A2zH/iFJ2xe/iT7L4aoflgC4ZyTB5+23Z6DzJH9NI7RKt++KQDMt72/NmV241
	 WSwTLWQlFmvQJyrCCFAPBXXTUB3JrNPV8gV/Gv/tNvVrTjjIoOAGoYWSGQaGKeMShfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j29xw7at;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7887E606A329
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7887E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j29xw7at
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjoRf1411701
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=; b=TRP1c97hEfgaIrtZ
	k5BVNHEtR2WxQrlyR/dRsHd97q2OQC9E9e9GdCOqS9r/cI/DNs2+IMcdHZOavXV5
	9BPK88fPg6OlGDDqem9i1g/Nzu9rxhajJosCtCZ5zA3GWEDXrO7HgqJW2PVVMYIl
	p1QYChBrdazfQrGfFc7bp2rb+zezrA4y2ZyyMrExUyiw4G4BuyZQfuKCWz9tgCpv
	AbpWlANB0B9N8rxAe3OUE5Z5+Aqrb5lknwMgRaXiMMz7IfDcp4V8jhUCd9IMyBrX
	f4VFCElpMKzHUuAGS2B2xk1DdvYlLkgYEWVoBHEvSLVtJpRNNoyofP4q9cok8HxP
	NZrB+A==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grt4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:58:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so3197544a12.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260337; x=1797865137; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=j29xw7atAgGO0JnEYWynrwGPvikLWAwkehhnhfPdABJOSXhL4x7dNZxrVYR4fOTjbJ
         UYEvxEzMC6+Tqajo51GyUDhMtSey/kdppBX+K/Nw82dN94dtXaMzJUYIkiGn5TVpR53Y
         jFFO483HlTCTJ759LdGfbInjhJ3t++wZU9Z++oqrtLMgCFmE8Vxi/puCSxd1nAltSObp
         qD+82P2YyA6JuJ9mNcvjcW+92CtlkmICNSmfWgtJkMD0GmNCVVh7kqb/to9LsO70xiBk
         BC9agvAHDT0JljQSzijEiJgwlFnmceShVI3htmyz4E7fY3jvQB8+QKFUMjDf75XlVH6p
         wVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260337; x=1797865137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=t22lDsGPOYwCIkNuPO6GN521161KcSGADd2ipZk/RZc6KddQXCwbgncMXyh/G59EnB
         pqKJ+kCjDEorEYcawWpkcoi29JMofP6H2gXvxzEZ/5QjCPibUqEiaxKv/gVBe5gxwBdp
         ZtuVqXkck7TOUPuIRs99qrDO1w7Wz0DCg7d0TbT8Zf/WmIbmjjQemUk0yhTraxkHH0XP
         5JFn4cbiENLhHopeCCH3uEqIoS+cqSjYW4VhcbOVd7BuOJxEestmACMto2KwzOBzi/2T
         j4sNG7gCa2P4kGjNru5qoLecxjLbfP7xlCoXLM9wgZUJBAEU0KCPcJsZzMOrm18Z13c4
         IOlA==
X-Forwarded-Encrypted: i=1; AL+hErF+mrtw91HesA9krVKjv76nlQXQ8ef8BGh396s2UvKgb+smVrj4NcOnBUvvR/xVRdhSha/ifkZZaKXrtw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0bhCThrOnu/M4SfvrqDjE8ecBFSQ9r8sryDJ8KyZ2X4/+ZjAN
	8YqJwHAmuOkodc87fFQ7af4Fejp2K2EmHtfB8yw1DEvQhJ8AeA4vo51QN1v+bL6E++zqYPve0Mt
	2iLkNEMuyLm13sS2N3JnPasyx+S3n+FatAN5pYx9ewjn9cECe2zWa0wv8a/5gUzKCWA==
X-Gm-Gg: AZFdTZehoQyft7Utp60uMiLl4oU+njSkAO/kIxTV8i6xxjmz1Vz7nUUwisUnnOBDWG/
	MvCsLSTJ4RxRDWrzXCBwFKgaU+5/lzIVhGIjQ8r/c7dW5qWqD2QqPi4DIZ2FJoWWW74vYaelcvX
	mEBdGchWO7pdx3ENmFUyqvdFcndaTG1NDCSeV3E3yGcPpmOC1U85AdB74sksG1hmU2++Dn39CSX
	m3k4tEeAaA/ogV0TVVrb1tGEYr7l6ni7WdUbdM3FL67a4YJ1vtIxi/i35u0yvqNOuLKeSI9HVyx
	pEpLd+30GFTQSHaGGRGI/Ts8rjyCL/Z2KwFipC8ZNG36n7J+ybiNnxfB7Amsa9mUSWLz/yaaBRk
	QcPQFRaADKAEKtbGy4bPguZv9zBxRZbihjO+gaKHh19dbA4uYB3u7vWiTeXFjDVeIajojKbFu+1
	qIsym5MgP/1aGi1cIcpnHHCGgoL4bAN+aE
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961161a91.32.1797260336889;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961141a91.32.1797260336412;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:33 +0800
Subject: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260236; l=2833;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=AY9n6Si+XRz7CE1qb+zV3ZhcdOU9RLJ7dL6t999LmTQ=;
 b=kqnaOV6QStrfVAUWc/GvRwaMLV4wBvZtMGpsxH++FoD95cKsHQjPgPBXos9ld7rRVE5yV46bB
 GP1mcIRG28DDUOXn2Zu3rTS/S/C+vaF+ymHpCO4cbCpeAdCnp3Cvy7E
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5oqOy9SKZo3y
 DiHPilMaZr7RT3QQc76HzRHpISoPkhBe+dRu6bzwIdIz56XgoDX414jJM8xK3cl2YSfs7pw6RRH
 VS8NllQRuurpglPSOx4burnEtB+ylYSHLgDjkUruBcHzA0CXjSJa7PUeTUOPZ4Vd8sogiA8YsBj
 qAJk3Zfhoq16Z+vZntzrge6xwAIE4FTHPPuf8kewr6FRnqNL4a6Z0qr7rUHgfz7/mFPuyIoJ/KH
 RAPyEI3O+XTQulBRGzVU8ZxwpvQzKKJgDGf69OI7/KluXmLfSfLrN+Yjo2BUcspL4KD5k4ntQ4z
 soTAMns7cjJwhsdWcSuLy8fDBxkoEOeukxvEyJwoE2z8p04BI//oKlIVavxBHjLmH7lMzcyiihS
 OHaoL9wsNlf++ahmnEl/tXOZbR7oXx5AjLysgipP2nhJw7KDGwXPEO+rufttiKdUe48MfKbtqxP
 pkf7AnhNcNkLQ7ZXJkw==
X-Proofpoint-GUID: lWRjC96uKDZZsFelGdt8YaPxe-gSQAgg
X-Proofpoint-ORIG-GUID: lWRjC96uKDZZsFelGdt8YaPxe-gSQAgg
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200431 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=WeSgxEC_AlvYBYuHqRYA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX9REEVPV/am9B
 AVHcY49xis1xmYOmEohWI+A9GmeWuaUdBzCeS69lTzyaDpIQincusD2e/9hxY4hxsx+8EIBBg76
 ri+klm+CC5JgzGM0kmU+8cfKBJzt2UM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

The Qualcomm Nord L2 cache has an MMIO register window that hosts an
Arm MPAM MSC, described as a child node of the cache. The generic
'cache' binding does not allow a reg, ranges or child nodes, so add a
Nord-specific schema that extends cache-controller.yaml with these
properties and references arm,mpam-msc.yaml for the MSC child.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../bindings/cache/qcom,nord-l2-cache.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
new file mode 100644
index 000000000000..0b38455e89ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cache/qcom,nord-l2-cache.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord L2 Cache with MPAM
+
+maintainers:
+  - Yin Li <yin.li@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Nord L2 cache can be controlled and monitored by an Arm
+  MPAM Memory System Component (MSC). The MSC is described as a child
+  of the cache it controls, with its register address translated by
+  the cache node's ranges property.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: qcom,nord-l2-cache
+  required:
+    - compatible
+
+allOf:
+  - $ref: /schemas/cache-controller.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: qcom,nord-l2-cache
+      - const: cache
+
+  reg:
+    maxItems: 1
+    description: MMIO window containing the MSC registers.
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  cache-level:
+    const: 2
+
+  cache-unified: true
+
+  cache-size: true
+
+  msc@0:
+    $ref: /schemas/arm/arm,mpam-msc.yaml#
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - cache-level
+  - cache-unified
+  - msc@0
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    cache@19870000 {
+        compatible = "qcom,nord-l2-cache", "cache";
+        reg = <0x19870000 0x2000>;
+        ranges = <0x0 0x19870000 0x2000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        cache-level = <2>;
+        cache-unified;
+        cache-size = <0xc00000>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+        };
+    };
+...

-- 
2.34.1

