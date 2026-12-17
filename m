Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489390;
	b=zW/ISi0C94MZYbze19tPItLaZohQkHOXDl65O/e9gDwaHUE4+X4mldFyxTcw/cXe7E5m
	 xxCUD43bg+Jh3p2IGCESFbk8y/E73DoEZzome9ujNdGTWZf8iyOQOTvxPxQd/YZ6ZNoXr
	 6i5p62td3JR+ZAY1dqEEQR5sKoK/QrriLl39T6/ZU3r3b/7ntwmSEmOWbIlI7svaRRtP8
	 GJW+9+3F2c2uIi/qpL9Tp0jYrTkFJar+ZXlxu1NWrRF3l9fKV6VhBgMrgrrlqbgthleg3
	 L8wXgpGB1UZw03dtpHu0ZdL42kI/PQ9wZNaBrNt8kwjhVN0R4W7swbPIU4jpQZXR34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
	b=VTjovnTDhfmQ/E+qv4kv9EzweKrkXIiZYBhf8NjBDeIG6XJgm76LbtJ1l+3ydg/8RW9q
	 6Nlc37PiXPI/YQGtQIFHavlgROh8RzRsnVViLx5TLM946+58+BQU3/xiQcVEsfbffZ9nx
	 iTArj5m+Brg1weqvbag2bKmnajk6ryssP99hJOE60Icb3vNzk7WL2XxKOq4kwAPGZ7BXs
	 f6YrQjXWH9HG1f0Fp05hlnd14IrHwjjXHqIhxRDswkCMTj6s/cM4H9nVOTPP5BlImA72N
	 9FAH6owYkcq72S64xomgbENwDELC8eheHW9hQRn8A+gqQd31cMuQ5FY5tBjyU8WYDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TMXFjDxU;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECCB606A320
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 06:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECCB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TMXFjDxU
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so193495a91.1
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 22:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797489389; x=1798094189; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
        b=TMXFjDxUm7cmG81xL0sBoGwOoVefs5hetqQt/moID3OL6mmjfYUR5XunJhf5Kp4ZRU
         0xnhWswuYFVg6maR61PCL7NxfCJvQcOSKSaYYO+crgfhURSuOLcmfaJe6fbuk0F2TSoI
         wr1nF0wvlXCCpvfiS1urBEFobDrt+5bHWIaY4/S/J4CQtw6IJ7H1GXMm8AFBffOd6IDb
         dvQ5iIq33Vy2SwDlP6i3XeWOXugAnSbmm81wqOkNbmeK6q4pfNYZWr0rkZDaNaDzPTAe
         kJqbH4tAZG6LDzfQUUnQRvmSvAhRwvOHsBwLpcLyfboJVoERFqhheqRF/rRNOjA9uV9W
         67kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489389; x=1798094189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
        b=EKYaFDttOiUM6W4qMup3W1QPtYR7aghKzwZORb/W9rpIIvedp0Ppo20jxM8rxUbCsb
         7PNcKHG0Vtc6Z9SKjEqaF1nGkq76DSh0h6pm3y0YZZN6rayCl1kktPsOWVCbxRFvA1Kh
         sXr5G26NIkA1tarBt9HbJzecTNeD1wvX5Z+fF0N5OGZdAEwqyLzvrZEbAuoDZ+EkLOOK
         Nb2eqe7gZHPKHp2oylU/zeTZghW5e1imoqNpT2F/tWf9J1jNL86gwRWYFoEuvs7At/7y
         cYf3eyIF8s5E1PQbhbJ+W0wJfdKkwQ5s84oeTTTXdYuuaSXV33uySV9P4rKbbE0/9cvR
         kGPA==
X-Forwarded-Encrypted: i=1; AL+hErHurz/jvFMCF/jBUOHRHdGHAeWaLfp8UbAaQ6r+YGap9vFP8GHkajUPWZ9PFgtFIoYY5KcocvubaGKMUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFaGknYM/UgqS2Ahx8W+oL1rIalsY4gxa6UFWWUIg9UY/IzswF
	Vzicj6ZCB90ezZW8RlBSzMkoU2kwG7bsII/zbeYLncuCTnlZ8ElD3VRhwfmVQozelZY=
X-Gm-Gg: AZFdTZdmRnh37XeDu1K1/165KNMde3ODZI1VtlcPzU4Rj5vYT+hh4tY7JHA3gb1gyx6
	JoOORVk3kVS4TOMPK8X4uKTdHgLw1TcDvctZWf39+V3RmtED4Awomydjs7eAxEa0wxYSHv3cphW
	FtAHU3oJikWaDVRlw3c7QUs9H9eTPgNfijnORfuX340WvyEFiqJ3lLepRK23uIlEpSu1epuwRMj
	VyeILgXP/vL9uOpFjB+7Cj4CuTFOTv5HGAFyBdQfV3N+i2PCac01XghJhIizcT6kDYSGQdwXwT6
	F2LBByq4vC+OAJx4Dx6PUKSjJRgkguyx0EWaPUIXdJ5BOCVIPAQSMwEyV5owojRRRAur8OWrUAm
	rS1qGNJmacLBOtVDtRWdrCeNg4R+UiSf3m/qBXblq8UmUVKw+p2AUDUcjIoOLmTp8uH/bJyWSup
	l88uuMlT4+9kcJuqSsflu67PVtCEbat0zNRI2OLM361iV9kmdVFZ88LAWVfIPXqA/efh6dwNzUt
	9QyVpjM+3sCMMF+ow3yES8P5ZeGRP9vTAZFlQIV0becdisVNfGvKyYB9VoVYZp3TzcycR6QD5BU
	BjySVl3ZKkhwR3qDDPzqwdGL5CAoBi+SxfbEY4mVqw/FEMHTboI=
X-Received: by 2002:a17:90a:e7cb:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b97001eb94mr588424a91.59.1797489388510;
        Wed, 16 Dec 2026 22:36:28 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm7325270b3a.28.2026.12.16.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:27 -0800 (PST)
Date: Thu, 17 Dec 2026 12:06:25 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v4 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
 <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>

Hi Ananthu,

On 15-12-26, 14:11, Ananthu C V wrote:
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..80c3f6b8c3c9 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>  
>  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  {
> +	unsigned int max_freq;
>  	int ret;
>  
>  	lockdep_assert_held_write(&policy->rwsem);
> @@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  		return ret;
>  	}
>  
> -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> +	max_freq = policy->cpuinfo.max_freq;
> +
> +	if (policy->cpuinfo.max_boost_freq) {
> +		max_freq = max(policy->cpuinfo.max_base_freq,
> +			       policy->cpuinfo.max_boost_freq);
> +		if (!enable && policy->cpuinfo.max_base_freq)
> +			max_freq = policy->cpuinfo.max_base_freq;
> +	}
> +
> +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);

I think I get the problem now. I think the problem is only related to
software boost, where cpufreq_boost_set_sw() is called.

What about this ?

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb114070..40f0456d025b 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
        if (!policy->freq_table)
                return -ENXIO;

-       ret = cpufreq_frequency_table_cpuinfo(policy);
+       ret = cpufreq_frequency_table_cpuinfo(policy, true);
        if (ret)
                pr_err("%s: Policy frequency update failed\n", __func__);

diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..1ee30d3d7ddd 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
        return false;
 }

-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
 {
        struct cpufreq_frequency_table *pos, *table = policy->freq_table;
        unsigned int min_freq = ~0;
@@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
         * If the driver has set its own cpuinfo.max_freq above max_freq, leave
         * it as is.
         */
-       if (policy->cpuinfo.max_freq < max_freq)
+       if (!forced && policy->cpuinfo.max_freq < max_freq)
                policy->cpuinfo.max_freq = max_freq;

        if (min_freq == ~0)
@@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
                return 0;
        }

-       ret = cpufreq_frequency_table_cpuinfo(policy);
+       ret = cpufreq_frequency_table_cpuinfo(policy, false);
        if (ret)
                return ret;

diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..17beab6eac69 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
                else


-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);

 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);

-- 
viresh
