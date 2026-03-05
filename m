Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3E13A9630
	for <criu@lists.linux.dev>; Thu,  5 Mar 2026 14:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.221.47
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772720605; cv=none; b=aj+Hf92kCK7E4p61BSSiOHWMoXWouZaC9jYI0l00XSSf3Kl0BS5ka78TQjRDOkmS+Ku9wG+vzFsb+Say+2S0Q8eTnVl6C0HjkHX5kRsB9zeSMNVLOTZzUMLEevxc/dwvlFPiN9RabVPIGYBzS3vhijoAlm7DU1jgHjeiUQN9gxk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772720605; c=relaxed/simple;
	bh=sXlEpa5xGWH7GoOlK3GYCqRUksRB8fDmtOdXpluYjP0=;
	h=Message-ID:Date:MIME-Version:To:Cc:From:Subject:Content-Type; b=IIEJ7YDZhjJb+487DW9WFsO0WvzxsTaabyQv+0fz4R39+sEBUd8s2vXXGBPHUFBO/heaRWKpnm4dbZwAp/vFxKpdT6Yvvin+fhphW4UHTlhbinLJLLNRdh0OxU3KHcwCHycch+7ZAv0ef4uVIml6Dg0urJEAkSjNY/UFfZJDwLk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=m+B+Ek7o; arc=none smtp.client-ip=209.85.221.47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="m+B+Ek7o"
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-439cd6b09f8so785637f8f.3
        for <criu@lists.linux.dev>; Thu, 05 Mar 2026 06:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1772720602; x=1773325402; darn=lists.linux.dev;
        h=content-transfer-encoding:subject:from:cc:to:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to;
        bh=qoXfGKyhdrR+sfT6VpQPye2d8W54M6G2FdW5OXm3WzY=;
        b=m+B+Ek7ocY691JSC0d3S0DFqELNCCo8YGYJqZ8zd6RTYGKcUwlKUSsaft65cJmjfJK
         ThSFpJaCQmb+viNtROxT+xnaXZpR2mpUWw4nGuBk+zaitXzGmqTjh9TNfF3QFFHrjUEM
         a6psZJlnyQWnRv89hWDHLKp91geVF5Gjnb69+R3r88sWKcLxvNSJ1/jK23M5bwygYAsr
         xEBm5NxbIF+a05uLMuwpCsDTb/oiXeaJObey1Nfjn/b3WS8v99dWHo4b3BmbyVE7DctM
         v7cFIkzePSnTFfTQkA1E2006LHoie90Fk8vvt+lnWanUGNOhRllA5YRs5BVZOW+SsI0+
         2L5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1772720602; x=1773325402;
        h=content-transfer-encoding:subject:from:cc:to:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=qoXfGKyhdrR+sfT6VpQPye2d8W54M6G2FdW5OXm3WzY=;
        b=tYCmkJoPd0MFKvU4tbbL4jnI3HW6kakyDQwnJYwCukHQWx19qr1lKs5EsstQy41gsw
         ClemHWU9kqSzJxTMCNfQ5K5Uiab+s4od2nRFG3rnbWNGV0H3EIZ4JjuVPlUEq3kpTq8S
         MpPb1v3ap5xXWgenLXROIEF6IS0WYBPTfk2x+ICe/beFh9k53QMUObX5/nrzE2t+RV0s
         XwMdqpKpo/GKkv6MAUV7swYenG8z/JhwNNJ5/m4UxnVZAzIsvUGFZ2bRUMyE01/uB1Uv
         wAx5O8kM/K15P2Bso8trz0s1ramzWP56RxQq/mNr4n4ACp5F7eVuPheC1qmzCWYQd9SC
         bKJQ==
X-Gm-Message-State: AOJu0Yx7mw8F9M7yGAMHScxVron+IMDFKOph+Yd+8155rDHvFfgOpEdI
	CQ76LeHaBiAX6SyJLXrjOgeW3+/eEzPfFpBY8wVaIy5i0/AaQ8mrhdcqyXCCIVfidA8=
X-Gm-Gg: ATEYQzzrn8+6r3V2SkU49BJIWA0bkvfHvR7Q8AQmNpVPw4pPN9/sN01io+idllN694x
	j0i6FwPYXW82TwDM2yAcfPzCCrmY6AZUNB/IZOb4nhUTfkpc4akC8HoLiMb4w/P8yi+Uh2Q6iZx
	oUpN2Xu8Uo5VTB+OAQBYrk3DV2LaCyqInIhaib39gJy7tShsk170EVSo12FOLyPWn+hnj5Cd5/g
	JK315QYZFbqSBOb8dIz6PvC+3EcfFwA2i1CN75hlOR36n7lSi6zAtFzzXF3PMe3mzEwHvCPBB0V
	5ap4XW/RVyzhBgWyvWtoIJdhkCpwbkm3TZ+FS22HaU1gnbvO6Aedl3rPcxg0obo8tzBb0VKNaRQ
	HbKLXqBVLDfNnTA2SBAYQTkW+4/doBj2MnTRKNx1kU+2I9rQTugdU1CpZhn1BEefYmG1KLuSGl6
	5lf8EnzbpV+tAYCKzqCjouUOlMDEHr8s7egHPCQkVrVKFT8LKVqoJf6QJsJT/LcHkS1a1+K6i+
X-Received: by 2002:a05:6000:2404:b0:439:b28c:d473 with SMTP id ffacd0b85a97d-439c7ffd5a0mr11343831f8f.56.1772720601742;
        Thu, 05 Mar 2026 06:23:21 -0800 (PST)
Received: from [192.168.1.199] ([197.211.52.77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-439ac9f3e5bsm40984021f8f.37.2026.03.05.06.23.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 05 Mar 2026 06:23:21 -0800 (PST)
Message-ID: <31787b39-dca1-44e6-8df6-a56ab7f60936@gmail.com>
Date: Thu, 5 Mar 2026 15:23:17 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: rstoyanov@fedoraproject.org
Cc: criu@lists.linux.dev
From: Ojo Boluwatife Fiyinfoluwa <boluwatifehonour@gmail.com>
Subject: GSoC 2026: Interest in Checkpointing of POSIX Message Queues
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Radostin👋,

My name is Fiyinfoluwa and I am interested in applying for the 
"Checkpointing of POSIX Message Queues" GSoC 2026 project with CRIU.

I  already set up the development environment on my OS(Ubuntu 24.04), 
built CRIU v4.2 from source on the criu-dev branch, and successfully 
performed checkpoint/restore of a basic process.

I have been studying the problem by reading the MSG_PEEK commit linked 
on the ideas page, reading issue #2285, and experimenting with POSIX 
message queues directly on my system using mq_open, mq_send and 
mq_receive to understand the mechanism I would need to support.

I have also reached out to Pavel a couple of days ago but wanted to 
contact you as well since you are also listed as a mentor for this project.

Before I start drafting my proposal I have a few questions:

1. Is this project still available for GSoC 2026?
2. Does the scope include both the kernel-side interface and the CRIU 
userspace implementation, or primarily one of the two?
3. Are there prior attempts or discussions beyond issue #2285 I should 
study?
4. Would you be open to reviewing a draft proposal before the March 31st 
deadline?

Thank you for your time.

Fiyinfoluwa
GitHub: https://github.com/fiyinfoluwa001

