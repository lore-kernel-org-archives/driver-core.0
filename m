Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660251;
	b=najM3q2b6Xsdha0ZrZIQsDTn69dSnd3iaWmTmRzZaNKUBfqcwoXS9gCQmnpBuJvR0bUJ
	 mSHbeFKuN8VDkzdsVzq6FXeHlZgoreZLUmq76BAGM/ejGYH62zycTVGcamcxdzUQPN01D
	 SwocBSVvLZnZ3SDLu52XiWadYQGy56z/QeBs2FEtUO25hS9MO92QntVmVcdETQild4hlV
	 v4HxOOjvzLOHgA4iqwWxbLm6UsQblRmYf9WzbDLIDn/OzORpRBLkJ7wtG2HvRdk6u8zfD
	 fAURdOT1yIFuLbtaDUAeTkwe3Ir/e9dUe6r8OaSx5ZlhhgxqTW1A8V4au9xC7NndiiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
	b=R+y44Lw/z4bzWzawns91AcGj4HqNpeS5ncHzeZsxqYbFBUA9AtrZtvQYPLFixo2k+1Mq
	 dyvHey7H12OYOl0J6QrDbiaZCizbJ3WEmXnICOQZdTKK2KFsKB7ObURVKYp0coSpT4zXT
	 13WFgBH0jXpA+c3XB4FRLLxoCDfyK8OXigHrMLXODSHql5mINXO5LwG2/PdJqOhN/d4Me
	 /Lx9oCJMjXefUkt8DocIRbCEiZyvHwbakow1rlchZPbxcEa51dfdgKBI7+tepHwTiROpn
	 W4Vg3mjZAvSGkqC0p+t0OLVmUI+LEgRYcDJYllZ3pfMt+VdBK0fCpkBaAddaCS3Lacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V2z/XXws";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A28606A321
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 16:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A28606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2z/XXws
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVIfv3728627
	for <driver-core@lists.linux.dev>; Mon, 7 Dec 2026 16:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MosQpms5ZqedkDt5LNxaWP
	R3yc51sJzZfNPel1TPBd0=; b=oJFSHiGm6b04O0nuPeYZVWe4EikklIYEuk3bgi
	Sv3nGT1noEfGyPETq548AbjoDxaM+DMISDkcAIPzRRnKtSukpv6qxPqbfMbbof8d
	Yewk4p9vs2dfcGY+GBTnGLRGb2HezrxGe1QpVt8EVTdJG3lJ7BjUeNn3j59ng/nE
	p7NjgyLMQ0UxDVMtMcRYVKmS4k16KGI0TmFpWuItoJgIJh61MThhBlulIohblG/f
	nt/v91YZ9oUs1m/M48Pwo5AhgPFElWDdChib3O9bv/vnPLu4ueMA091HMFqQnK6n
	BcU1K3FWD87KYHUlA0DOCwgtOyvpgu8laSG1VyXiKxjjug6Q==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayhbqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 16:17:29 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b5f6a28d54so53318667b3.1
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 08:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660249; x=1797265049; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=V2z/XXws+8F+1u4YN/v8iRpqVMEYQWsQ0rUQ5OxJ0IK96oZ35Wf+qHu07hzNzVf1eE
         utW1a7VdYVOSs8gTSM7T17MuTSuyWqf4aSPS/WtcwWVkcy9O8i+098tRT7KOpgbRZ7H9
         bg9rk4gp3wjyAl5mXpB5xgF93KKxiIz9naNAba/J1Ni8ydQU9AOce61S1RcduC2RR1JW
         3VHlla1s4bhDhDDnAiHOe0QEErCKcoInreKPU4R3k29zBcHsHSTRTTLl/ogyOtoMt4Ve
         VmAGLI61tblyYK1qBX4CkVMHLffeeGzXHLQ8O4l5W8YDM4PSMzJF4YJgL9jONlr906YT
         757A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660249; x=1797265049;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=J2r1w0Y3kulbMkikHBDKfDis7amvWx/HZMr+5xfoXhtPkF1ldooAoNSj9FzHELP93R
         OOmofkGIWFM6qoKHvgo4B3UaRNwpWT0XmV44f2nQlFhYDeYovOYDRu3keUvu2uUpqrSb
         S+mQ617nUa7QZ9P+0PpyCK9uLTO3imWkO6slSub7kXaxoiQzvuXYPWqPjmGw+k55pFLG
         rIBwO2ugU1gvbTqHrSE0pmTVZRHXieo7Cy0EfJlxcmN0U5RqdgGdqJW6GD+L6a3Zp6oH
         6gFeiYzwGrd8cJTZfWRWehFEUBioGdAZGzWgHO9NOcXcPHhBMAl+rg2Sx8vR1XIn2L+i
         Nz3g==
X-Forwarded-Encrypted: i=1; AL+hErFvD0Hr19DgXh6QnVezE53Dw1h9hms/t0AIWhuw6YmQS7uFLk/FvZ7wNxPurShQn0qJAHK2LXgAJ2R0Zw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFU54imQIqWzY92+/3ebCrihXSIfImt2eLCKmU780Zl/gyqRGsa
	bcSGhk+XGNBMzNtI2xeOyuKicwfu3qRsDGBxtaO5bGzpVKP+ABnQke81VjhNNpfVYNqKC1Iu68h
	N7dhMJshSbUOxr4l3VfH7K7z57YkQ0pFEgA0xGnUeIO6OlW5uNjnrxRN5Kfi1X5rvQA==
X-Gm-Gg: AZFdTZdtNBkGt4HcRW0N5OzBRBm8IQJ6gx3LcAvhLaEfCfmqqVHkAx0jO7h0pCLqPrW
	qfBO2NupFddoliJ6dkYBc79ziqz/li2UHmzciItQDTEIYYsZYcuFLIwaNdhJWzonSAUVJZorDJN
	iH+OOh9IgMUL1iDNS9ecSmWUwrkBRAKl3n0IBZeMonK58PtzM3CkSr8ST0SJMreYQcRuBv+OJzT
	Whzbo09FF1U7+9cIjaZF/ikgjhz8x3VI8oQKm3WvyI8aCyolZrClM4O2Q16QAuOFmUb1TnyV5Dz
	wFo1kl8bKOKyBhHp/SLE6r/ll3LOA6+9wJHGc0txEtq8TkHJvCX8ZI5RT7I0Xty1HyZHO3h1byS
	86z9rsrxNxOISY6A089vxhHj+i/SkzPjsRt0+2/Mo64iw5U3N1DKxiL0=
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624437b3.52.1796660248585;
        Mon, 07 Dec 2026 08:17:28 -0800 (PST)
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624327b3.52.1796660247950;
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] remoteproc: qcom: pas: Handle the remote
 processors across hibernation
Date: Mon, 07 Dec 2026 18:17:13 +0200
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oyw7CIBBFf6WZtSQwtihuTfwAt6YLBkbFpKUCN
 SaN/y4+lvfm3McCmVPgDLtmgcSPkEMcq1CrBtzVjhcWwVcNKFEriWtBrUg8xMJTik7cXRzEZLO
 4BuI02lLjomu1w7WXZFhBLZoSn8PzO3KC42EP/c/MM93YlU/9H0t8n+uF8mfJZhZ1YQhl16AhJ
 lQOlfV2g3KjDRJ6bc6u23rnVectaTbQv15vcv/tzdcAAAA=
X-Change-ID: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3145;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=DQzC2T7ZzjlcrZMRjI4oxPzc2TW+Ttl4v8p8Fmb/TUU=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwTpgETyY5/HB6aL4yrhGqELVq4UsP/V643u
 pyS3F3Pv5CJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcEwAKCRAbX0TJAJUV
 ViIOD/9xKVbP42eUn11Bzg5r7JpyQXFATmDGRwgPCTuiZk79nWvWOOF8e6GS9SgxFPSl2JaZD0M
 MDZKPnSKG1cEzFXz1XeE8C5ly9lJ+FIdTOutGBXwsR1YjvYCqNjmcah/2u+4Mn+VpdnaKKa1+lg
 chdpVlHjeF3dqKy6fFRpBGsDqV2EaAi8z5HEDBUk2hS0gyKphoNzKwRy9k6mAQmkLqaeUKGssky
 nwSK1aLPVurKAUTbw8Yivn6VuQPY8jQJxKMrWaRDFVKvBYUIDu81jmBY+c5SOgVd/aINp4ReHOd
 atHPOXuunRFvcq/truWdADIT7JTCBnQn49N2WfGoT34QgPxrogc7inIB/skM5+guhimqQyDu33M
 sU4ohxfNedk04gGVhTuYpH3aL8R32N4KFisX587f7QNo0pg5kQv4kqo+1GemkKjYt9EJ8fJJy5F
 3gJXSvdGL3DIAsexbz27T+ZtFOAe6K56TpGdar9SDo9lIFeiyTtBqxwKdWHlvZ1fixrWLJ7UOT7
 RNT3e7KPuHeFdX3Ni338hx80zHUCoodz4q9BzGKTEX4Ams713HrVUqWyeAh0ivDBF0EU8+4r1+6
 unev/pkNbc7tyeD9ywXm47efvZb+ulTgpwswOk9mqIzFMMC9BjSFSOvPs6Yj/d1+lPnjW7pet6o
 O8eVeOYTAbR9CLQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX9HtCGLhZjoY0
 eZSByTqBeqIY2h+LrrPTFvFfPIXWRQ4PNdvKhGP/ZfH3YROyrBNz1G6MkoSeSj7V79R5Ib0mX8J
 tq1fxCLqkzatrPzQmqfTyxL9QdiJ3ZrcvGK1wBHRDvFQ0EWYFqfvZcSU46YS9tAijauh1aCryjx
 xqPKMFJ1a3g6Xb9yfSmFpxdgiddSIjSP1chaD7C4QQ8610BJfjmTPGVfzhGUawiPRQ1T/Mx8DOn
 hUmEocHmvuF4FUveTdQIfxwGM9mT6tntG/H06vIq+j6V6IQF3hmQdQeLGQMZR2d9IAxMRafKJwV
 fzTneoUNxYtNv0z9BHBtdGOt3Z9TYU515sWDYJyV27CwOtbsEFwBOFJ1s0G+2D4Tqs/f4VGGx0n
 N7u4QzjEyU984JJzEgbnJP+shXYoD+IysPJGNVdNpxvy40g5RbaY8b5kwJCS321XXGF5Y0jOuCP
 JM1SDy6GYLQ1+gzvLtQ==
X-Proofpoint-GUID: W65nC2pSnt5jTHoJqJE4R4mA0DFs3rW5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfXwa4SyzZeVyGT
 EtJaUAPGI1ebPaJ34atkbe5+7G66YZNbAsRmLAp1oU4fVGzXL/mBoleqE6sPRMKDLOEKRvtOCO8
 0bwsh8R7az1FaBcbUyjwA2VLNgJrx54=
X-Proofpoint-ORIG-GUID: W65nC2pSnt5jTHoJqJE4R4mA0DFs3rW5
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16dc19 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vNNW9D6zRpuwPAGVfsEA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

The remote processors do not survive a hibernation: the image is
restored after a power cycle, so the firmware is gone, and the kernel
that loaded the image may have booted some of them again. The restored
remoteproc driver believes they are still running, and everything on
top of them (GLINK, APR/GPR, the audio and the sensor stacks) is left
talking to a firmware that is not there.

Unbind the PAS devices before the image is created, which tears the
consumers down in order through the device links, and bind them again
after the restore, so that the remote processors the kernel starts are
booted from scratch, the ones the bootloader started are attached to
again, and the consumers are probed again. The first patch adds the
detach callback the unbind needs when the remote processor is to be
left running.

This is done from a PM notifier rather than from the PM callbacks of
the devices, as devices cannot be unbound and probed again from those:
probing is blocked for the whole transition.

Two limitations, both about the remote processors the kernel attaches
to and cannot restart, like the SoCCP on Glymur. Such a processor does
not reset its end of the GLINK transport on a detach, so attaching to
it again only works after a power cycle. That means a hibernation
which is given up on after the remote processors were unbound leaves
it unusable until the next boot, and the kernel that loads the image
must not have attached to it before it starts the restore. Nothing
enforces the latter yet. Ideas on how to deal with both are welcome.

One part of the second patch deserves attention: binding the remote
processors again probes their direct consumers again, but not the
devices that depend on those consumers through a link of their own and
were unbound before their supplier, like the SoundWire controller using
the clocks of a LPASS macro. The driver core does not probe those again
when the supplier comes back, so the patch gives every platform device
that lost its driver along the way another chance. That is a workaround
for a gap in the driver core, and I would rather fix it there if someone
can point me at the right place.

This depends on "soc: qcom: smp2p: Start over after a restore from
hibernation" from Birk Skyum:
https://lore.kernel.org/r/179158127177.70185.5691100900886332545@pm.me

Bjorn has applied it as commit df7a6d730249 on the drivers-for-7.5
branch of
git://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git, but it is
not in linux-next yet as of next-20261204, which this series is based
on.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (2):
      remoteproc: qcom: pas: Add a detach callback
      remoteproc: qcom: pas: Unbind the remote processors across hibernation

 drivers/remoteproc/qcom_q6v5_pas.c | 286 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 284 insertions(+), 2 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1

Best regards,
-- 

Abel

