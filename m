Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822744;
	b=4mVV9EQdmssWsuj/fX0ivqLw5zirdaFBZA735YhCncn9HqAHZNlnkepdYoTozRJxIiwB
	 5OlaVTbyIuXIRNyjcO2/G6DFivv9dNFGOyO4T3nlTAlvGo8LM1lHC/NdI8xw/kQyzxYdk
	 BYtle0agy802DLqvSOtdK8pYvYc9RrzXfA9/aXOR7RoU2eEObXobdgza621j7wcR2zngF
	 8gxX6NPVGsMM+V2G/wRmjbil81gmuIDF+5k0bBwv/9H66ZzzIAjtKchqp7TR4+cQuAfvV
	 yuDjmRSy06XNoggM1Ltr0IDmfelu2BK5jMWOIpWC8SUjIqDz0PEa4Y0ZcfMcciWEXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
	b=h/mCVQQOcWXZIFOP8ZWOFtOsKshgWNw2zgrpMwnus9Ce3qOBzi6Ntzqx6jJ17FabPbER
	 ogyluySajwVPc1eLAE1gC2WlIb8ZA8HeKBRmDueIxYzP5kKlCDtlcc3N9Hji0OCQM0JRV
	 TeB8DpELvXMw0TC446Edk+uWgB/PNtcKB2Ke0buhIG1yufK4nfy3qNz3N//eTy4jvwdEl
	 /udWPmjCuyk5/Ck3aiLQsNIQ7VyD8O8T01fVTNMqz+0OVt+2Ii35r/nokEgh3v4gsZjGM
	 hS+6XdxL5bhCTPM5m8wcfO3Nd5PzmJb5Pp85ZItLaSLkiIgCYiU6SSorPUgtwHH9Mzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHGaHWD7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E21606A31D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 13:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHGaHWD7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRLX3665740
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 13:25:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak
	0OU2rTdM=; b=SMcbvUErDAc37/QA/2RKIup7brQP2EtyQhNIHJXlE4euZ7iZ+68
	X7d4gay1a4TzNiDwGZDsMVLD/sE6xMKlnZcrtc5Aa2EmRE7BpdyVyV8IGNMZbHK2
	THZFIsQDLIjYIKH4T4cTfh+0lahwp5CULk/JPqVSaIynqPVYFNpS5wJrGZOo3WZ0
	uBimwJMpyYtLu9MfOpoItBwfaMtW0ziF7DJDMUbLMNuL4UnXV1AHIG2QiOWnPjpc
	tQWfItJnR3n/69kOewBtk0eUKQdu938EkECKYPBWL4bcQbX85+2zE/BS47SXpb4b
	v+k+rGbMKOnPLXfDc1DPA8Pb/kGx15rHiYA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aanqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 13:25:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363763b556so16502241cf.3
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 05:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822742; x=1797427542; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=EHGaHWD7owLli32roT1N68zr3+3lMLUiNLjGJcTSr0AwkZkcjMZOpeSzwnb8ySNZWn
         FHD9kLuEUBJutUb4LMsFFP/+X4Uv9IpR+0EbpLGddbcGc0gqjgZVw+8qSrVi8cHbhkP6
         kRoOopOYzN+Y8JKcCaLbuDICtMVRxIlPBxYmpEnfdmUuWFxXHwY4Eq1ZsQtRp1TnNduD
         S/pjA7r6L8qVGVfQ4sbyZOnAljgauf0YMqWSFVbUydCpbk2xcj7eaP/ri1qhCKSRt8Pc
         xd3ZLQ/6YyZwAeO01heU1LvD8bPGeHozvUX9Rd0A9yp0d8iu6ya/65fAyWF/o7skVOGu
         uE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822742; x=1797427542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=vDuRp5Y8W92QFEs442S4N/drUUYkCmSuMVkOtjMqtMTwjiu5ViEl7PBrrpe8PEgjwb
         6vwzLTRK378okjLG72jT/KN2NXvFHOMZeNxBhNwIsRwxwfoA5WGV8m6ygPavzf5FTBFM
         YWdtI+ghnZiOQOfH8j8K7aPx+W2QsQJDYAYVFEoTqu7jFjRzRrZkL7cFMaDAgHlRcdlO
         JlzyHaQ4sS/WhNyqcQnT7hdifIG/imiYYg61mHeDd1aPkNOLiwxOo3UfCYX5jO4bB5xL
         fo0SHtmFzut5yzo3XOGBCsbDQAwym9prEjYZGuDf6N6aJxs5/gMCVHbslFFvKk9LMd88
         eviQ==
X-Forwarded-Encrypted: i=1; AL+hErFOMdTy4IWuJlFtWAxQ6By4Ce4NxJsN4WlAyrRpReB/dOCX794C4xf7wBfzioIyzPgIZRZjEEEotW4nQg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8KQ7rCLthjGJ0TpCO0vaNAEw/mD2x7B98ka0/Rq0brLSrAvl5i
	4mCz9piK2ECGcIypjJsXg2fOfzLvoScRgnegjdx2w0fqfq1ZVEt2GhDZHfYCCk7siK/5H4wJu3S
	fN9fDjXiTc0lvj8CDcA/AwZNtw7RbYwEq3khWauA3/TnU/qj7zRa5B+R7+90wgtT4IA==
X-Gm-Gg: AZFdTZdIa2xmomo2PF/C5pjp8JmeNvgkVh9oOixYF7VS/dzr9wDWMP6myPsCBP34oMA
	y30r5iA3lZs/KD2mPxLK20wrIYYWS1c45g6/vRvSz3LHYmeCAQW8XZo+5ADxNW2EluGESyL96fI
	ZziC9ysBybyFNOIax4lcqagtEdmi53p+iMz1sTo+V7Y3+8+0Pw2Jc8AWjBvC1NF7LJzNjZ3Ow+r
	fHHACQ5B7JjGE7X07Dhxv26lwPFcKZ3tM0Qs7ynHcXVQUEb0RV3hRrwpiyMNlcrR2NQNtmKm96R
	b2CZ6FErxJieQmyYnGpGZQlZxZum0f3QKuIwhXsluCElPMvva9UHh9Z5PMSa8L9yy41+QJIdCkL
	PR8ckr/ePRwgt/rCZJYprokocpBhsuup6VpgslTAB0b5tDDos3Kk/3ShAwR5cOPRcseIl7qEqFs
	Y46QEtO0LtZcWmoKOLZkyYQ+lYQ+5qZWM=
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860951cf.0.1796822742229;
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860631cf.0.1796822741698;
        Wed, 09 Dec 2026 05:25:41 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:40 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
Date: Wed,  9 Dec 2026 14:25:23 +0100
Message-ID: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1956d6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=ewWVJuhxEyt0jBo2YUoA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: nxWMroBuS9SjGe_uLGgTLY20mX1lzZKg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX4LdU3jJCNhDI
 g5uJqEWMN/6z2gDh7q1xuBdfXcgdczTuncbfX/IQz57w5QuifVu52L2S0RruE9Lkm+GWifNGPrx
 /6xW3Fvmufu5Lc1utL8g9gOT5NrB9eNpICPOgo5DoYfc4Fk4zK9Lmb6zKJw8CNUHc9e3AFkmh/G
 rnOhoPB7RtcJI4TLKXHXJUOQp+5zQqVdQvF6S2rimWcgTLWznbFJIJtr8zjQI1MEa4WdFBnBM87
 5ssloYWtFiVD7lFNBH8GvR+GhQocEQmqATjlY4V2j8aAjtF4un9yi9N1DQBgAukxOHP8iyXQfJg
 xdXJ7iA5C1iRVujph1Cl696WlEzCEXmFOPM9sr6DSSFQsVEbWdHiwrjuMkeU5q+vojOkhUpHSUC
 psoO3XtD9RpPJCrrG3LaH8/IYP4gEBoQCp5FYz8SW1/e2EFEMKnoGFjfS35ICY8H1sGz6V/mUQ9
 NpyDH1Og0FBet9rUS6A==
X-Proofpoint-GUID: nxWMroBuS9SjGe_uLGgTLY20mX1lzZKg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8JzLb+nm/dHz
 icD+l1ZdbM3+j/Zzk1C7uzqwRwJt9/ioL40snimK5Nc2HZyK6LDWO9KX6XdRNzUwktdYEC+hqdF
 rXlXc37bCJy8FC/WUZegmQBVPCajiZM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

While working on fine grained sync_state support for genpd I stumbled over a
couple of related problems around how the driver core manages the devices and
the corresponding lists for sync_state. This series addresses there problems.

More details are available in the commit messages.

Kind regards
Ulf Hansson


Ulf Hansson (2):
  driver core: Fix race between sync_list flush and driver cleanup
  driver core: Fix use-after-free for devs in the deferred_sync list

 drivers/base/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.43.0
