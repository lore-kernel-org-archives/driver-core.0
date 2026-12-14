Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260263;
	b=h7AsYY3V4KuBSwrl28Jif4dPkQroewjCRKwLDHEt+agLYSNL8OiSenI0ISKS+JpUh610
	 KUgM+JFVa0SSp57LQJYJ3MOaKwPlSe6YL5yXSZbbQsB4Msx+TuS4PuIYxrgAiaUVr/6q4
	 ozYv88ezGymOeU8bL5lqfCfsCGsAA3gXrqL6DcsvjivOgWKNRaFMXVHDnmUwsOjJ+nOGq
	 A8prReB8kxI1GD/nsQ6JKGixklqJ3WtHT7t4HR94Hrxefo0bJM+qMKPwvS4mBPnzlryQx
	 nDW2sj6k3EqqIaHHVfV7seP+ktNUK2ucXprUeGyiCSNhq5d8z1Npz+7pfbplqhvwCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
	b=CnswFcP1pF3sQw2foBBiETA7WrEj6Ter4imqpJW2soW2C5XzPKY3OIym+yfYWa61PMO1
	 qTPsjKwJ37jWct/5mo89w3w+O/L4qrmPAX20jmKGLNb+wKbNIF4TFKAVM54MHi6FXCfJT
	 jcjpoNvNMneGfNE895PQnXJMjV65Sa9QZfFlRRdGFKE4OkajuvAfPJlc7AUZ4xQVgwZSm
	 sihtQTOViB5p3+UX1teRLQT/aIx3m2msCN9sVPJ34UfLu8K9frH2m6y6Li0+p5ZtdNnQH
	 /eMBbVRuxxsE6C83HgJtlIHsI5uOywwKIkniZidslZt7s95nGhGpv1AIXcBeZJk3PfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTPwopLw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76844606A32C
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76844606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTPwopLw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9k63114182
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=; b=QIPUVNI61C8nEmqi
	J6DmdKP1P7SFednA7p2Wt/r1gDMvUvVH/AdNbJKwPYwibsoUvUdIV83swMJC/3qu
	M4GpLlj2VlE13W945ibKQbrwIBJ+2lCy4lBUGGYxxKVHc7aD+s9R1HIP7KCQut5r
	P2zeIKny089A1Vbb5S0GTz8o1yeVjPAbCXnHqM/GnM9GbwnBDqRae9w5O3/Yi7JR
	UWXz+uTbK/Q+qJRA5bm2ROpvrO276Y4W0Q3W4cDyN9X9rsguNS+V8L12hSH3+VU7
	uGOZqIL8gP3y3wMgB1WVm7+kuAD6BL+uMABXBA6Ac51U840P2g7DLMLD2bp0NfmZ
	YgniPQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgeyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:57:41 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2102137a91.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260260; x=1797865060; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=OTPwopLw3fa7XEEjnJ2YFIzSXkDzZEohSXrWPXY3slfE2S8WT0lT46z6erKCUUW1kp
         7APg/xF79gyRuHrpRSf7V5akYDDu8mdhik1NRpLnGtZI1ToNT55qs/ckicOBkfdrTlT6
         0RfUE0qbZ7wVkGIt/ZRVHp8Kuva52zYZyjofwhjfzaEQsH2YVX2dwRNkA3Ybx3hU38HQ
         9wvaJAUhzVPcxKNzzYYrHwrh2hva75Oev3YBNAJOo4IzQ7gwQit3Pj2a5+hc04nSnWND
         KADMlM4wfkT625CJRdArKuvZdnjmR0CszdRGwViP7UUDuMPmf5/THEphOykZYfbX66k3
         uJpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260260; x=1797865060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=y1XeNhH9/sPrdBFJwldL0nYyLSd2F1NlOF+guDPBEJXiwmvJ8iEgUi8Lp7UZ0oP52M
         OUy2PHxbfgkZBqRcX6o260zfHAX08E2+M9OhHbg/+D141aO1wEW1d7p5TT4kTY3IRmNe
         uALKC3jrz1AmckC1qI6jwG8n4YczIGFOcWpmWZSbqoOa0KwpIlEnvjFwiDnWu4rYu6nu
         9yr+5CcnQkrrA2L44wUcIN28Q0zOSMB42AU89X5xCVF3dC2xvLr2pYUMpKqIJNIVU5yE
         eP4jJyP+HWJSC0hGPPRe6K75GAfPPibi7OmS1YYgoPeJ+w0vh18m/v4gjw8gBozPJ6GB
         qC8A==
X-Forwarded-Encrypted: i=1; AL+hErGbjI00gQ1gFov2TiZsqgvaC4WdTVQt+o0JibE5pzqGMwnLBf9twApQo4K6rf/rga6+1f4iHOjMkGkb4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEWnv+Ylk9qXEjBO8WI4GEe9QK1RaB4HuZNgDlnKcmXEMCNCJul
	LMk4Ack9znzuuJlUsTa8OedYoGaJDr1TkU3Fhj/XY09IC3n87j5QUesspaTsmijKtuC5wEg/mgP
	grWxQoT7omwcVgNf7EacK52OyoXScGygzePwQ7te2BH2x+/+3lO9U47Nj6R86Go1itQ==
X-Gm-Gg: AZFdTZdWtPFjT9SEhomh2MtZKdmHS9Q8k9rLLGx9KkPVPYOZd+8VbOfH2XlkxFshV9j
	hP2F0ZNgU6Wbm716TNqNWemr26BOn2Z3FQH3v2ukGRsD/xnBocOZfFyLP/SfCP6wKQEPnhnbMky
	rcEvch/BRWSclH8iyvs3LdhrXFZx/2JYVhEAXcFj3Lw/YtmN0f9a/Q7y5jl5zJ8P5Xj2p0y4AFp
	nMhJ5s2V+sfSycWVdykIrSxHdDBgM56ABK4vMfVcPnxfcJ9fg3PWCfJAFuL5qGdCXI/6h7lm+Mp
	sHygpQWjXv4Hewq67jqLNgDnImqJn0bi8Iyq5i7aRFbZII5sIurXDm8DyoglXuS1Y6F3dRoLyT1
	rDBOdE6JsOGF2VLXethi9KRbUGD04/E3mVE4bfIaF0VFrf34jDGqqwQ12woVNCzyrzfkNkVu2H4
	QUVbclaBMztmi1l8he0La4cZL9DxKaxc/4
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685886a91.32.1797260260109;
        Mon, 14 Dec 2026 06:57:40 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685855a91.32.1797260259527;
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:29 +0800
Subject: [PATCH v6 1/6] dt-bindings: arm: Add MPAM MSC binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-1-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260232; l=3721;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=b83QZ87lvDW7cVqZFQ78BzpHRgeIAf3mNUnBNSqgzMY=;
 b=LCXQcIJT92QGtwN7uDBMhIJaMHTqi2OhziuHld3nId6p0MrIUaDzLDcwfJvShk0Etc4a+YJXp
 RHXKNenT8DXBiS0sAa5VgQFBkKfbahvTtDLl4pea/PjFyAdI5C+a3i6
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-GUID: mrVSbx_sTrK3kz9a-kr4FuY-9HQm3cgf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+n54aACBkoFp
 lMgNwNgMAjlvvkZ+ugKggFKV1qTC8wLg38ktmcOA8B7Wgjf4uk4BXoc1D9t7RSb4yNufuOyvonj
 mM50ShSf3Svf1dBt+Tx5MgyRp621/+8W8/roQUF0SvVb26sPFkc/o9hDxEe8H7SzsHpiWDXQAiz
 Acoej6F2t6iprnN/e4HV+RuthBwi94IrqeWDanXQsQou+wTTc5yED7xEdGJIqa38Ls+hnEgJLfC
 q8so+NBrCUPEFIofxBk5iBF2FJ0ISOYXWI51kegFw3M60sZpRiaYu6PGACdPEQtXuf1kk/cxENu
 7JxsolgvloA9YfLcXkA4R52d/YFfIJqoSmpjaz2VgG2Bty6/f6Z62A8nfIJweHZ3d8vyh30fmTf
 Nxu0CLu94eUUA0m2KGsoMw84sM9bkI4b1VmZsvj5V6pdFRFuPL22l+Zaiz2hSaSKKnu8a9aHZHh
 dW7OL2xZw6jx1wFgY4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyymXIPLRIg41
 eKbxknnHIRlGMjJeV/xOjdUpR2PXBjcGN5eKSj4VykeoqfssMwBhAqKpoLCB/beX+4jJU5CvkVv
 DEj5ZZCz6lajUNfW7fM98s63l3EGoK8=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2003e5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=UiIo4169r_Lw2UoxLg4A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: mrVSbx_sTrK3kz9a-kr4FuY-9HQm3cgf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: Rob Herring <robh@kernel.org>

The binding is designed around the assumption that an MSC will usually
be a sub-block of something else such as a memory controller or cache
controller. A memory-controller MSC may also stand on its own as a
top-level node, without being nested under a dedicated controller
node.

A key part of MPAM is we need to know about all of the MSCs in the system
before it can be enabled. This drives the need for the genericish
'arm,mpam-msc' compatible. Though we can't assume an MSC is accessible
until a h/w specific driver potentially enables the h/w.

This binding covers only the properties currently used in practice; it
can be extended as additional features are needed.

Cc: James Morse <james.morse@arm.com>
Signed-off-by: Rob Herring <robh@kernel.org>
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li and Huang Yiwei: use oneOf for the compatible to allow both
  standalone arm,mpam-msc and the two-item combination; fix schema
  field order and yamllint spacing; reduce to minimal binding covering
  only properties in current use, dropping RIS child nodes, the
  explicit arm,mpam-device phandle form, cpus and interrupt-names;
  replace the memory-controller example with a new top-level one,
  showing the MSC as a direct child of the root node ]
Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml      | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
new file mode 100644
index 000000000000..c703cb87c3f4
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/arm,mpam-msc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Arm Memory System Resource Partitioning and Monitoring (MPAM)
+
+maintainers:
+  - Rob Herring <robh@kernel.org>
+
+description: |
+  The Arm MPAM specification can be found here:
+
+  https://developer.arm.com/documentation/ddi0598/latest
+
+properties:
+  compatible:
+    oneOf:
+      - const: arm,mpam-msc                   # Further details are discoverable
+      - items:
+          - const: arm,mpam-memory-controller-msc
+          - const: arm,mpam-msc
+
+  reg:
+    maxItems: 1
+    description: A memory region containing registers as defined in the MPAM
+      specification.
+
+  arm,not-ready-us:
+    description: The maximum time in microseconds for monitoring data to be
+      accurate after a settings change. For more information, see the
+      Not-Ready (NRDY) bit description in the MPAM specification.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    cache-controller@30000000 {
+        compatible = "foo,a-l3-cache", "cache";
+        reg = <0x30000000 0x2000>;
+        ranges = <0x0 0x30000000 0x2000>;
+        cache-level = <3>;
+        cache-unified;
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
+    msc@40000000 {
+        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
+        reg = <0x40000000 0x1000>;
+        arm,not-ready-us = <10>;
+    };
+
+...

-- 
2.34.1

