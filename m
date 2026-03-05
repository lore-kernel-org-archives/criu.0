Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BF53A7F4F
	for <criu@lists.linux.dev>; Thu,  5 Mar 2026 14:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.218.43
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772722186; cv=none; b=Wj5u8XBTy5pdinUZNR/z6f1MQm8cpcK++7oMDQuCTuDVwDiHFQ6iedWV7qt/+6T6XnEL/EvwBPMFfiFSdpvekWdJ85SrBXivNEpQxo9DuiR6rfa5eRGZdxdOAgWP0mLbffxz67Ao5uUqL1XV76nX/+3r49TSgriPtlQrsbbKzkQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772722186; c=relaxed/simple;
	bh=2qpomqVIqBfcyY1PBf3FojclOIaMqtmQ6JnN19S3Sik=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=gK3DUnwCUcm6rN9veubQ7705zKavYBofwkW9v3OvBDNDuBYdmDDAG9PbrSwsVdXcfxpDH6H0HxxLdYdWDSOV7LELwaBNSX5zscRUBoD1uuFiwt7/O4BNoTjC0Pf/1maLItZWtLEM26NiL+AZK/wlnKtIlWos+2ylMSxiGNvzs9U=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=fCSGAYMo; arc=none smtp.client-ip=209.85.218.43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="fCSGAYMo"
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-b8fbb24a9a9so1346022666b.0
        for <criu@lists.linux.dev>; Thu, 05 Mar 2026 06:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1772722183; x=1773326983; darn=lists.linux.dev;
        h=content-transfer-encoding:in-reply-to:from:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to;
        bh=l5UxWIY2uVhVclXk6aUhbc5h9yGnWC9rNnqGHiNwySI=;
        b=fCSGAYMoSbM7PTgeLlqSzgJMjWWlCRHfNL/Jxj3lLMYD5XGDX+4siS8C3zFuT6+ZmV
         zTzi0g4jIynUpvPGvyJKp69ICNk5rY1Kpgh+ALGMG7SPOuLHmcLS6UrEvyvtUU00Mjht
         3ieZ2DrTcgsQ/8FKV3+o2o/na1O+7AAEAB5maJAFRhI/ArMJWpvD0AQNGca+AEM/esUH
         sfBYD819CWKiZKVqcYKz8hJ6sku3Wwd9R1fwAn2yx3vTKVJDxnUjRwuc5tEFpuKdGD0J
         Rty/tETIb1io3GcRXTOMafSD9dFYqTERYWEb9IIh5RUvZs776aUFfK9UufwXQekkVM95
         9e5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1772722183; x=1773326983;
        h=content-transfer-encoding:in-reply-to:from:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=l5UxWIY2uVhVclXk6aUhbc5h9yGnWC9rNnqGHiNwySI=;
        b=XbUKFNOSnpxbpA8ISfjRFMISIs4kxROxqhyDovNHqDoUVKzwlbgIzaCuIxY/qXVqye
         kTDQ8TeWlslWmRPRxCAH/VM6v4ew/K8Intk0Bhhc0m6BW8/OQVgHlBeeWQkNau2w4LBM
         Ls3Cn3yBKD4l/R4ZdqlBDn7GKgZapwnfxKLr9p8skDCo4kVnLIuP6kw9FyjfpPX9nEu0
         5dDkcgZuJpx8voJTFFFbjNVJncZ3MRkjlLAkTvrJSHsttDIJwJzKWZsWKasanmcDRZD1
         t/sXPTqDlJt8cdeZYkOGnT9qN0pLRXeyA7OS7u1BFm1VVZJAb7Upp3IX534chsMW3/Dc
         zOnQ==
X-Forwarded-Encrypted: i=1; AJvYcCVXa4o68DQemEN0sYhnmSroL5HKgLblp2NFFYrSIn+SsgcThznZ2rgm1RespapkrN6lN+3B@lists.linux.dev
X-Gm-Message-State: AOJu0YybL6urOme7DtDbkRDcAMX47d8q6KXd3GVxPmFRQ5QPKDzmQ1GN
	nHErl6bCrWlQ3stHhI+GTqDwxTpapBzj3N8/SQPC7sQn6HOtNnc4VTMI
X-Gm-Gg: ATEYQzzc5RFhnvu7D1qKCmcODcOvQqcLOopJoSjN1goapKYkxibN4ZK/4AHkMwJxRH2
	UEgDXcIhsY10RmXLzzp1gjHq+YR2hKMLlVkHfuf2xQJOCU+mWjoZuo0eg2y9psaT/ZHEa0Du8XC
	0LRC9IhBBZo2YxV/SGfLGLg0EL+JqyOPOlUrvVplL+4ULfR18gC87E5Nrzcigt4XKfYKwLvSOY8
	15Fnm19D//fJN9/rl6xcTP+zXaD7CWkf03RQXYC/28FIKInNfxf2wjvBMLx6DXrYHeN3wDqNfoJ
	A86m1YAAefvGD5ZQ1ZxJSRHFGXwfLIOFqAN26RQZyXrxFgqOU0N5znlkFbCxTZE3AvSgs0GY+Zp
	lRuPPzH3G64NRIJSPbWWCJoPWYvo+a3tloYTZkpcqjoRSk1MLX1aIXm3/fbfM+0tRvggA+DanG0
	DhqoX4H6DQ7GLxTs5gANS7t4VvNpVl08A/BocRogQNXQ8NdJojiabu5uD/E/d/5gztX1jdG+qr
X-Received: by 2002:a17:906:704f:b0:b94:1555:f077 with SMTP id a640c23a62f3a-b9415560850mr83195866b.23.1772722182900;
        Thu, 05 Mar 2026 06:49:42 -0800 (PST)
Received: from [192.168.1.199] ([197.211.52.77])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-65fabd36219sm6594452a12.3.2026.03.05.06.49.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 05 Mar 2026 06:49:42 -0800 (PST)
Message-ID: <ad2db1e2-1bb5-45ff-90f2-1b1e7ad92297@gmail.com>
Date: Thu, 5 Mar 2026 15:49:33 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: GSoC 2026: Interest in Checkpointing of POSIX Message Queues
To: Radostin Stoyanov <rstoyanov@fedoraproject.org>
Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, criu@lists.linux.dev
References: <CAKko492rpu16aFs7EUABR_HyK8sEV60MRE05jG98pSETH4_Scw@mail.gmail.com>
 <CAK5NjLuRv=XFQV6FfP7kgByc00r-Xv5Xhgwn2mhAXoL5NyEXEA@mail.gmail.com>
Content-Language: en-US
From: Ojo Boluwatife Fiyinfoluwa <boluwatifehonour@gmail.com>
In-Reply-To: <CAK5NjLuRv=XFQV6FfP7kgByc00r-Xv5Xhgwn2mhAXoL5NyEXEA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Hi Radostin,

Thank you so much for your response and for confirming the availability 
of the project!

I will make sure to CC both you and Pavel in all future communications.

I will start looking at August Fu's patches at 
https://github.com/yuntongf/criu/pull/1 to understand the work that has 
been done and what gaps remain.

Regarding the scope, I understand that the goal is to implement both the 
kernel side  interface for undestructive message peeking and the CRIU 
userspace implementation that uses it, with working tests demonstrating 
correctness before submitting the kernel patches upstream. I will 
structure my proposal around this two-phase approach.

I will share a draft proposal with you both before the deadline.
For now I have just one more question before I take a deeper dive into 
August Fu's patches.

1. For the kernel patch specifically, should I target the mqueue virtual 
filesystem in ipc/mqueue.c, and is the approach similar to the MSG_PEEK 
implementation for Unix sockets?

Thank you again.



On 3/5/26 15:28, Radostin Stoyanov wrote:
> Hi Boluwatife,
> 
> Thank you for reaching out!
> 
> On Thu, 5 Mar 2026 at 13:15, Boluwatife Honour 
> <boluwatifehonour@gmail.com <mailto:boluwatifehonour@gmail.com>> wrote:
> 
>     Hello Radostin👋,
> 
>     My name is Boluwatife and I am interested in applying for
>     the "Checkpointing of POSIX Message Queues" GSoC 2026
>     project with CRIU.
> 
>     I  already set up the development environment onmy OS
>     (Ubuntu 24.04), built CRIU v4.2 from source on the criu-dev
>     branch, and successfully performed checkpoint/restore of
>     a basic process.
> 
>     I have been studying the problem by reading the MSG_PEEK
>     commit linked on the ideas page, reading issue #2285, and
>     experimenting with POSIX message queues directly on my
>     system using mq_open, mq_send and mq_receive to understand
>     the mechanism I would need to support.
> 
> It sounds like you are doing the right thing.
> 
>     I have also reached out to Pavel a couple of days ago but
>     wanted to contact you as well since you are also listed
>     as a mentor for this project.
> 
> It would be good to CC both Pavel and myself so that we are both aware 
> of the discussions :)
> 
>     Before I start drafting my proposal I have a few questions:
> 
>     1. Is this project still available for GSoC 2026?
> 
> Yes, I would be happy to help with the application for GSoC.
> 
>     2. Does the scope include both the kernel-side interface
>         and the CRIU userspace implementation, or primarily
>         one of the two?
> 
> Ideally, we would demonstrate that the proposed changes work before we 
> ask the kernel community to merge them.
> 
>     3. Are there prior attempts or discussions beyond
>         issue #2285 I should study?
> 
> August Fu created a few patches last year (https://github.com/yuntongf/ 
> criu/pull/1 <https://github.com/yuntongf/criu/pull/1>) but they haven't 
> been reviewed.
> 
>     4. Would you be open to reviewing a draft proposal
>         before the March 31st deadline?
> 
> Yes, please share a draft of your proposal and we can review it.
> 
> Best wishes,
> Radostin
> 

