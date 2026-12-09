Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831508;
	b=KjHLGEIQCwpz3skcn0kkOVh43wpsXxYRYT0rqqYlIsX4UpqkZqoH1RsmfXEX9d6/dM5T
	 c/pKwVvO3BhL/zI8igdY2oiQZUMK9VC0Ho0qlX1KA6hQRhqxvfYp9ppLyRuy/8HwUXlNo
	 nJiyccpG6WVszOeSi0aWonL3XODNaU2JGsBUgNzz1dwRgzirjiLP1wzsrMrj76p8GOtdI
	 C+7KK9gBvornWhGCiQ9p00i6Rws7FYmzMqGTnEmxb23ppwSE8KgJiymMZSfT0q4m9j7mf
	 dr+E8OpyXLrYyOF3jBjlVgcJZH6I65AeyyMF1OX7fI3PlZCN7NxS4QVzXzArIgpDpjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R/GQrGqIJuoJ+1X3XzsgyCVREF4N0Bb8MQSh3OsPvSQ=;
	b=BBhanzxfhrYZ2LA6cFw+B816G+G/+lUuNBjYqRT32RhiDERb4Q0qXIloSKjXpD/lo0KL
	 a+By7yoaGTWoyAgGVwkKdmvfSUZP6HeZNBliKHYV8edzitxQTTIhnZHBI3MwQ07MlCgUo
	 74hWRsmw7XNd5waBgE0npzJLeonLcORrRLa/5C37kVOJEfjrPDtWHbH/vWDqmg2zgz493
	 qI0UK8qrzwTBQGivXOocctYBHpmLxDs7wtrHwPvPpmVYDySIZ4crjR7zMv5JvQvkZUClh
	 cNO6bEucwsD/irRa5ddf4kErl1QAcfpO+kNkj10WLBJ2TtM6Nq9fcpFOgHlObK6dRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMLLplW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFO816FH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F49606A31D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 15:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMLLplW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFO816FH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee06M1658572
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 15:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R/GQrGqIJuoJ+1X3XzsgyC
	VREF4N0Bb8MQSh3OsPvSQ=; b=EMLLplW4I+Lonr1Lgy9ObJTJSTPDCkcozXg7XB
	GD6W1MUD+XHU1G8NuYyrN4o5IZ96XhvuZGSurUuLw0SVu5KmPurSGyshzAnYVYeF
	rz0XvBQoMP5YVfdupW38O0IN31PBjcJAl0Dv4v+vKQDr16ZuyK8WBa4YBbcg8Geg
	CeOfBypD53W8nj30NWNGah009W7IYMEZPnoJebGy0rXXx/QjfmEbDStdFVnF5UAB
	gPtjLbBsugD6p3W5EyOkxn1x3ZxaXMSBmlGNlzffkWI4PVQC3NLsXeTQATIIvu4M
	sLKtPiyRVUrSkxMM1fCsLzmDt9sG5ZrO9YxH8qBvqmu0rjUA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8djy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 15:51:45 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54af6c38092so14123321cf.0
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 07:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831505; x=1797436305; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R/GQrGqIJuoJ+1X3XzsgyCVREF4N0Bb8MQSh3OsPvSQ=;
        b=TFO816FHnFNP6eLwjYx5JPzwT5L7YdedGFDsX7DKw5oC2hZstNDDumOy6CFJvkt6vI
         LGYy/nRKWtzDBSW3/CRWCriJE7BtSzdKlWD+wCISLiIKQHDEr15jJlmVzkyR/xwoFJjG
         dH9ii16ec5HusqIAKw4SmOwMrv4wQk+RdSIArnCvkNxrUtKS18CAyxowxDotNHk5aljN
         hnVRvA3r0bW1jA7cfALheYQLZidYGve76dxIqb5N7HJV1Se9NcPRQ02txlT3s+VNxSvg
         C5qL2gCEMsIHsD6wS7wyW/IkZ5Fr6WcMrDX84mZ48YC8+D6uybZ61KcrFtoiUqW80aWr
         ozpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831505; x=1797436305;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R/GQrGqIJuoJ+1X3XzsgyCVREF4N0Bb8MQSh3OsPvSQ=;
        b=vmn4AAEqLAAknslmtxiVyvuOoUiE3QVi5+RRK1+qvKsfzVaWMJwToc7025jhON+Isw
         L54mVyu1+XfDe3BXRTIS01tvNZ1wtpIgm3n+KUTXXDSQ1CDWTGo7mbXS72KrEkDJWbvZ
         ltPV3aNaTYp44CegF3q4MpTpojZ2LtNdjpjaVRiVmfxOIBuarEHHt/nt59w71EPnWnj3
         8Y/25/cwVMqYgAebE/nQf0KShnlrabtlkoN4nCk+Eicsfzal7MuudsaV4ktDbakO1xPR
         1/NTci6ZQ1F7EkUzK0bA+FTUlwt6GTK0zdzBE+jXqmo1tGvBOA5Mfx4mkhHap/VxLQoG
         +JqA==
X-Gm-Message-State: APuU4Z+Fk6JZYMAYrsTqVTRhFKnQP7zzFNmKeCxEtCKi4r6bMP3/0V0S
	v+5kE6UPoEKvO9dj0+/5v5D4ZmrITXAOt88IZNA3GXku8GsNBM+6K+kMX3I1w+daXTj4v9KpX2p
	zTcEeJdsfO/B0UEBIqvgjuPoAo2CtLtORslRayXmYG7QkjFt5KtgXZEU4LEyHqM7xgg==
X-Gm-Gg: AZFdTZcxQBEddKFP3gwoUgxq0xl/zdi5w+FN3Vpe9kKkQA9vhltMVNytiEzAYRiMyXC
	vfIYCHrnV9Izn5Duo9RoLZ41MBYEgQgGxpN5LUtOVLUJ2wXKtmOiagqldZShWTK3Z0FYRoHU/Hb
	9WCP3XandYqzLyxXJisUvlGpsjIaKrtgqYU2MjPDlLYWJdJfBekl/F4XNxMBChvkuDsiwmQuk7m
	+IEuu1nkDD2ZDz0tISe5sUjoYrEs+8qQ40LSfP98yLCfu/XTguFfQEp45CFyfIfOr/cRhKrHyuS
	spkcCBoVdD8rCOlSbPbifZuQk5KiX2ylgZyBTRajbPWLiClxW/lV7i2ff4y7W9X/l/803Qdnaxn
	sF7Hl+q6qXGOvomUPbweqRbxYh+w1agEUSq1SWW2ybL0m4R8sNTLQYHggqNPuJZdCgTeHhhyYnD
	aojnB5KjKmgKcqu/76xlSbB6hNdQ3soiuAOwEJ2ybssBIgEKQFhs9OdqepI9uyTgw=
X-Received: by 2002:a05:622a:509:b0:55d:30c0:237e with SMTP id d75a77b69052e-55e7da3d041mr46419851cf.45.1796831505211;
        Wed, 09 Dec 2026 07:51:45 -0800 (PST)
X-Received: by 2002:a05:622a:509:b0:55d:30c0:237e with SMTP id d75a77b69052e-55e7da3d041mr46418901cf.45.1796831504454;
        Wed, 09 Dec 2026 07:51:44 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm45137955e9.8.2026.12.09.07.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:51:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:51:39 +0100
Subject: [PATCH] devres: honor __GFP_ZERO in devm_krealloc()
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
Message-Id: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAp5GWsC/x3MQQqDMBBG4avIrB3QASX2KsVFiH/sUDUyAZGKd
 29w+S3euyjDFJle1UWGQ7OmraCtKwofv81gnYpJGulbaQaecKz8NfhlSYHnuPMPlhjBOR876Vw
 UKvFuiHo+4/d4338mmq4SaAAAAA==
X-Change-ID: 20261209-devm-krealloc-gfp-zero-ec88af5258f2
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: driver-core@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1714;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=SeaTYx7WU8/Q7JsfyvEggIhgeGD80knJTXgJzYeWifI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXkP+Jkph6NANFlPlXj183Vyjme1bY3eo5EUO
 DGyVl50beqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxl5DwAKCRAFnS7L/zaE
 wzcaEACG/Y6M+eM/NymNyxytcfYQxYBa6gkpy4M6vh6TnVU5T4fxAyQ0TpOcAvA2R5Yq9iwHQCv
 ekufh5ElJ8sYxutr3l/9aOpDJ/9Zbem+ZG6etkqfA0yOnBOpKW/kBlnFGvRHxMYYtrgex6JU6gW
 slKWskCqZogIjYazjx37+9/TS/zIfqCc8MF6nyNnIhf4FUgAFMoRet91pGpF0JR7FHsKx2K/D0v
 BZ7TG9og6NpIjjhsaSb8nmArR3lCkSw0Z32lXklAkzQvbI0/0y7aks+5OvpYUrIZ/w5N4LzPHtm
 B3IPiyPoS/75vl9wLVYwGpbJT9+It77008DwDw38RS9MCj0hgsIsi71POo1ZWDNpzWGHa3Tk7F0
 4S7HEw9yKxie5qTJICBpx/gVKtWKgeyX+DQGGDc1/AagSjZl6i/Wnue3ueEl+rmjw7hDl4v+3qs
 cVN1ByAzJhPdMQ+NRPw3gODz+kBP9YlqEFGB1F9zyeP00cwjPSAFBGgiVStyhLPR2MEw4LTXaq7
 geonMNHzDSB0U6ae8ENQkaOwOtdwlGHOn5+sDWFzNOMTcPsaPcURayUinLCp3Mgj7LEbo+S7qh9
 5ZbU6z4qTtkoHq+QutfO2GkJ1alspaJS6V5/4WQQUtflaMkdbd2OBUW2LcaGJ44pqbkYYZrGumT
 OIs9BF6DUvk6EWw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX1QtnDt6ZqPbn
 lmOF/OdAipG3Q3V0SGPXprym7w6p5+GEi/KcTIJPPX7kMLflqjOHgBqOHOqAYviphHVYr/rgrUV
 MdOP6o8dVN7P+3/wf6MOsrXbiSOeDd0=
X-Proofpoint-ORIG-GUID: 9KzVRuLN-JiyUhbPDueuEjKlCC4nTIRr
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197912 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=E2EcSjyyMl_5jR3spWsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-GUID: 9KzVRuLN-JiyUhbPDueuEjKlCC4nTIRr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXzKVC/obH+1TM
 8qpGeTKrWFujjJugXUYtBW2Tu5pvz9AllXzilsan3rtJEi1uie8s3OKNqmFEgkf5pg/ifeSTWRS
 8sdNx9LTUx4DcdKF79fwCT4ECDJEybQZ44DGcjI5ivl3HmYXe8sHTHOSAGtWs5Fx9r/ydDRXhLZ
 0IErUzLw30+Ki53970boT+lqChkUZrsrnFAF93Sttff/zpZwXPmi5YsbuxIP4tiXGp/i1znyL/H
 tqHl+7uR5jKEcs1095F4+SzBy37l77MwdJPpNHp+sXdmr0OH4c/M6Ba7PYvV1OrHerOSMX6rG9I
 pkbeulHCXU8dkCrS6+sXW7jU8Ic6HJkbChwoooArlAqb1P9e+ueFIvepIXzaPghtmq7Um9qrIq3
 jFjVnSqnNTSoav3IXWoCW+ecK6kXQx5gYiujcKmHRDdUC7rMFDOSQaG+h1tc4HVctRzXvYfmGuE
 3l5MUMnBP8TaFdwYt/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

When the new requested size is smaller than the old one, we return the
old pointer as is and don't honor __GFP_ZERO if the user passes it.

krealloc() zeroes the memory beyond the new size so make devm_krealloc()
consistent and check __GFP_ZERO as well.

Fixes: f82485722e5d ("devres: provide devm_krealloc()")
Reported-by: Johan Hovold <johan@kernel.org>
Closes: https://lore.kernel.org/all/axK3MOd2_xpJeyMt@hovoldconsulting.com/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/devres.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19f97a30571d229629129d25b6d0be..4b52164cd9b8d53efe9d72335146befa0dbcec6b 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -1010,10 +1010,16 @@ void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 
 	/*
 	 * If new size is smaller or equal to the actual number of bytes
-	 * allocated previously - just return the same pointer.
+	 * allocated previously - just return the same pointer possibly zeroing
+	 * the area beyond the new requested size.
 	 */
-	if (total_new_size <= total_old_size)
+	if (total_new_size <= total_old_size) {
+		if (gfp & __GFP_ZERO)
+			memset(ptr + new_size, 0,
+			       total_old_size - offsetof(struct devres, data) - new_size);
+
 		return ptr;
+	}
 
 	/*
 	 * Otherwise: allocate new, larger chunk. We need to allocate before

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-devm-krealloc-gfp-zero-ec88af5258f2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

