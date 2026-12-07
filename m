Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660252;
	b=FB1RoVnvZismpDiIC6UZndwMFhJ0nLKHG53jNYlETW8hNjYLiEdpl9EEHkIFj4gnx7qR
	 ibwMyYFAL8xWjujTnedMw04TWrAhmXsqK5XCzhvnimhl0KigcpwYUtBfnVEwZ1WSIAo/p
	 XLYyPK2Rm4qtgnlDdzH7CTyDnrxDD9xGK1wICTbijFQWB6ylr4LM5v6hMKuYTyQMnb/XF
	 DYJARhd19C8MbgE5yZDqjwMbF3kEuoJqyLR/8efBlo//2vLTbmb6qRtpcinHk5aNSwgPd
	 8W0jRNAK4kgRS+Y2d94EszMMwCZEyqzntMQJYOOcJVCnYW524UfPf3XZjwV26SSwufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
	b=Ctijt+bjiS0m4yooMu8vV8Yb6o/iRhtleKXWm0XRiRA00mU6aJiR1Ef7luuhW9189y/H
	 C0qiDkssU7EartzQe13q4aPAWMhIIOv0jaFQi1GGZ2swLlD56ipap9NDOWwzc2rjWXt08
	 RTe7mVSXc060ogUg5JEJNdYm0+JecXapmqAEYR7cH5l5s96eTfA8urwfaoAbbwdauc1kt
	 FGPBYaBvMFFapz+fkMhtDyrXCYlrsMDTpf2ChB0aLKQ6xi5RMIzXg8ZA5j0D78R9KhBhE
	 hlRFGMosif0uTFlR2WFiim4Xus4KdyRLfS+uiVuNFi6ksdVilknhR5zEMdaoB90MeYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IUCxQMbo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE45606A33E
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE45606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IUCxQMbo
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FV4qu4028666
	for <driver-core@lists.linux.dev>; Mon, 7 Dec 2026 16:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=; b=hH3NNMNrX0JW6aJc
	xLHKEMhECE1tEYZMb9ss74CUaffjOfT32whhyWsmmuQrQ7K6xyA2NEjTzS0TbOaS
	DHJi3LlOhWe2f3ES+XXm9gn0U7DUYLZHBy42L+6lInlT7gHc1uqeckZaUybM2dKV
	sKQKVULfX2OvuRx9gGW2FdbuOvESvlsDK7u1WsleuZ5yyheNPMKN9aVNgLRsNDY1
	243GbvJ+HbVSBS/fr6rT/NiKBBZhxe0zg8ZIP4KF1a8XKG/QYVjugX2vIafiDZxu
	MoU8BQkp3EwzElIp7nR8fxUEPzcnNJNI94L+bISeG1yMxr6el+YNDO2xELSIyX6m
	hyzMQw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8vd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 16:17:31 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-68017322711so156836d50.0
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 08:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660251; x=1797265051; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=IUCxQMbo/0kctcZOeN0dxu35CiQoCoOBWBX6YPmDH3lze1e0axNpZes/mA4nvR9xJH
         0Wtzdkathn3l5VNjLUWF0nfTNcEyvcXbR1t8N0ws2UxSrJAALmkjr/yYIrwAe4bm2W/e
         h8HDws1VixdnDruiM2K/0TnumwOc6L4qUsvnYSAfW1ZYExvPqVODc0t9NkulWcn56tWS
         2ZmvR87AG9+VB7KE/JnGEiUC1PShYkFsiMGCp79dIXBMzN7dYUyvzvKV7W4GqJVJMkod
         /DqMxZGcOYoW/IrtXaz6/rm9bWoS9BhEwEUlI5e4OTXKLBWlxl4iGgCpyCEy/DCrZ43c
         pIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660251; x=1797265051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=AGOcR8E6VYFLWWwKjsw2ybQR2lSUj8WSaLkAX3yQQiz6HiF2P5ie3iKWC+8oX8k4JI
         3uovL7YgG9oYfGIR5q+ccP6Q8NuVVpHW9eBuX8H8HBovyLf4zOOG5aKBBhpdimeNtLUP
         DbvgUR3myeglAmjVvnb0PaRz5ITuJQzxd6RuuNs5q73TyV3Q3SaOr3exg+1lIQEvygJC
         MigtttHbRPHQobqjdpb33NHFmA2+KLE2hClPncUhek0iTQESHc1x9MXDhv2KT9Y8Q/xr
         TIQ6zRmAFBlW/T5ry1+T7L2yqzN+bXEmuOSHid2uINIFWf2l5Egfl32pm0v4u3MA7iBv
         eFLw==
X-Forwarded-Encrypted: i=1; AL+hErElj6dwMMqJkpdi3i8/FAOW5qNMApusxhMqbAnjPj1ravnWlQ/h8HOgMBlnqn2BnYVmbCeDXxzUQwVKpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGKB2U+jM9MB/uePqzfR1zOUPCwpjd45uROSvrGThrICk1EqUGX
	v3uiwxoP5ygsLGiLrubzVeM2v3sF/QH2O/V9dWARzGPnmSecFcInaJWvyJg1Zs3GMmYbJQVY4dH
	mEivVLn3nQAGAp7oDTTxQUpzZYXHy4jNzRcr30B5Eaxme4Xpg3VXqkf8R/QNvWgD8Qw==
X-Gm-Gg: AZFdTZcpf8GHOTZPAsDJGuRjMlD3u1PrqDhMBCiJkhQfEHN0I3+RW24z8q16VZ9Br3E
	GrGz5QwpviLkE74wvte9Z2C2Z0StgHx0faNW1lD0aiC2lrEgIDqA57R4IkgEeyz6i9W6MpKWXVz
	w03grTn3/iD11cb3iLQKpJCyO7lf8IoYuiiN5qFgPm6m2JE3V1RqbQ9yRp4Evzgv6Ton8adMDEA
	+Zdbr+Kl5N8BZEdzs1d9XsbAcfj5vYP3cfA7IrtDsnQQhXcm+3gW/lS5Ji1qgX/t3dSS5blmk+Q
	zlsUwimiovx8JxC+52oLvOe/bv4uIr5hzC8/PwJpG539DOnAyu8pN1KAH5pEJcixmgezxdQMIk8
	B7TUAp4G6hq4OpLE+J619AX1zIPykRpUAU9/ChobP0+P1wQfBHTlaMzE=
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501485d50.159.1796660250415;
        Mon, 07 Dec 2026 08:17:30 -0800 (PST)
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501460d50.159.1796660249765;
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:17:14 +0200
Subject: [PATCH RFC 1/2] remoteproc: qcom: pas: Add a detach callback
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
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-1-86f0c1345aeb@oss.qualcomm.com>
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1996;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=pjXK0fxAkwxD6/ohGrW60+1dcPxRc/cOZsm96zxhC0c=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwU++jj2jBUAEzD8jFoFtMhQwNC89wD/zdul
 Zfd66StzmeJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcFAAKCRAbX0TJAJUV
 Vh2NEACzKRWIMgxDUpJtJ6k12kxyZUKUwxBBpJgeC55IIgyO4o4JKtMRnp9hihoTFzZ05Dyl19v
 R8foi8PYGoe+iJniOuZXcTSGMz2oS1KEUeS7Ktww0a7MhuDeh9TqF5MQNkWBRV6rPdO+6LI2HBa
 kaK9w/l+8SXdEjE1OtjOfgbHkVguRaZ8PtiGduAS1dCXotDsbduZIF+EvNDdAIM8IuNzeVbQSoz
 yw7vwBtRQjxTBNgZu0HJ+H4xoFZ9hMWrEZrmLwrLBJ4yd8GMSjfJrppOFStwolMpATb46k75qIz
 Eh8adwHpYgfs5iSqMnYM6trikwcrCUkooICqgTI2u6xLqT/FXERGkVEhYWfPM/rPIZLP7wUCQQw
 FpVmxAveKwUZSG9Genc1kyKfWE77geEx0Z6bdfbpryLit3sFRPG3sOTT98Dpvqia/7vX8ilNJTc
 pE3a1gob1kqjR0Qt1HCaq7UCoFXkLmv9dqCQ1ewTRaFLwfhsYDQgqNTzVWjD3MOkxUgt+5IQXvd
 4f13s83j5MENbqJPtKtppxY6tB683E+Iq45kQCWrf/L5SKpOgVRJzrqYCcA7yqOZoDba4GDRwzG
 c1neOBQUd6n758wca3pD7xZ5CFdlHNqFDO3dzHR3J4lqKSDpDJRku2baOPLRq4RYJEO2VxlkumU
 m+jtX6PCQ3/smmg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: X1_3GHmV8KhZBT0r0BXTv6K6kneSiCaa
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16dc1b cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=7z6prjMRDAWq1reYcX4A:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX48sfDQ6OYbdW
 GVkgppXDnlmiXg5SrsgRkUSqrbHjvwWs/pOu4rVi5buVCeMpS90spxa10Agqga8LJSIvXbWwLCE
 h63wzIC/8unWMTioZt3Tw1m0sELf8Q9cirXsGHyAaLTHtw+TVmYl5X3m0pU5SPyxE77rAhO/3xW
 5XXZYKqQWdedMlNyCahqJB+a2HCm78onhQ4RBp2FixNqnHaNGSSAcqjLJ0TCW2phWbPJ1RaYCnV
 UehKkrDNaGe6dDUvh+9MyrBYkEkyiFrmmVSqHXE76kZQoHQKkp0GhjyqlJ3EPJr9/zPBmZM9y6B
 hE4+nY74zdwPWTh1443AGEDHAtxb1MKlV8cCrJq+I8KwtixxJnVVz+rUPUhrrCQEZ3dBVbz65k0
 9c28x8T555JSlTc4BugZWBn2I8guI18PKpyu6TIWK2DS1hEtSKwWL0GbzZ3k91EIlvn+s/k+UfC
 VjaF5QVd8Gr00n2trBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX8rBFdwE69Yag
 FlLDH0RiYS16K9QNjHLuwmNdvpcSsIF34fSL8Uwpp8RfVz3ppKQb9byD47ODIxwiwp700yhNgI7
 dyNauup8HxSBXtbWKQh5yXg1CSDr7Bs=
X-Proofpoint-GUID: X1_3GHmV8KhZBT0r0BXTv6K6kneSiCaa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070054

The remote processors the bootloader has started, like the SoCCP on
Glymur, are attached to at probe, but there is no way to let go of them
again without stopping them, which needs firmware the kernel may not
have.

Add a detach callback. The remote processor keeps running, only the
watchdog and fatal interrupts must no longer be treated as a crash of a
processor we are attached to.

Note that a remote processor does not reset its end of the GLINK
transport on a detach, so attaching to it again only works after it has
been restarted, for example after a power cycle.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..b29ba49bc93e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -606,6 +606,20 @@ static int qcom_pas_attach(struct rproc *rproc)
 	return ret;
 }
 
+static int qcom_pas_detach(struct rproc *rproc)
+{
+	struct qcom_pas *pas = rproc->priv;
+
+	/*
+	 * Nothing to tell the remote processor, it keeps running. Just make
+	 * sure its watchdog and fatal interrupts are no longer treated as a
+	 * crash of a processor we are attached to.
+	 */
+	pas->q6v5.running = false;
+
+	return 0;
+}
+
 static void qcom_pas_coredump(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -628,6 +642,7 @@ static const struct rproc_ops qcom_pas_ops = {
 	.load = qcom_pas_load,
 	.panic = qcom_pas_panic,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 	.coredump = qcom_pas_coredump,
 };
 
@@ -641,6 +656,7 @@ static const struct rproc_ops qcom_pas_minidump_ops = {
 	.panic = qcom_pas_panic,
 	.coredump = qcom_pas_minidump,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 };
 
 static int qcom_pas_init_clock(struct qcom_pas *pas)

-- 
2.54.0

