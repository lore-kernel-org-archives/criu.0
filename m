Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157D824728F
	for <criu@lists.linux.dev>; Thu,  5 Mar 2026 14:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.128.48
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772720814; cv=none; b=jdjNlb0Oyo0Q5SlByAQGePjuKdX175sGmB7iSRqJDsv/GEl7+gsICivDA1XEziHrorQ8RSk8vg8g8izL56O+XeKEzGuBoCWK6jT/mJlqviyMRkfsmBY+tJ4Or5dmi1JUesuV8cWdWXfL0w6BLHLTO+tfehz/N0vI9g4cBrVI+Hw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772720814; c=relaxed/simple;
	bh=IlGCngYtkZ9l2Oe4XEUvmbY0XBDwTw/SbgnRZpG/Bew=;
	h=Message-ID:Date:MIME-Version:To:Cc:From:Subject:Content-Type; b=BBEIdMJSWWPDofIcAF/vVycPTIMDQnZhziPpKdfzCTZVARKD1JPaxvWo3orh2AcKqJ0A6pa9J8qNY3ffFPJVRJmY0BSX1A+mScWF7iaKN7tKeN2Kdmydw/b2zPTSQ1LjSwdGIlhPQW+U3GQ1xekqeLaNYTR57pJUQ15EaA/ZnxE=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=jE1YF0GK; arc=none smtp.client-ip=209.85.128.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="jE1YF0GK"
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4807068eacbso68094625e9.2
        for <criu@lists.linux.dev>; Thu, 05 Mar 2026 06:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1772720811; x=1773325611; darn=lists.linux.dev;
        h=content-transfer-encoding:subject:from:cc:to:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to;
        bh=42xzFN2p7qVpdAlPJqe9M4dokLnyMHGRhUifyOaeO0I=;
        b=jE1YF0GKXCeiBf9JVgzRFPuRWcZHSENA5CZJ+qXaSY2lwwqQd52m9l5Tk4ZBERZLk0
         r0VKCrVywBeSyKSiLY6i0CZZ5TjHvhV8Zpdfc0jEFQDn10Tf6XrTpNlJY3Sdk0c3SSZC
         HbPkyZqttFqhBUwRosESPSawJke4t9Q8Qscf14lOf7veNIyIMUktVSVlV2/6KZAtRknh
         KbZP3p68El0BhxUh2ngZSmYUu9leMS/O3OaletrRjXoVUK4wdWfCy2EUrZ4eQ/DDcYfo
         DmWBNnFCba5mz38blT3eDk0/aLLbA47U+xeDu1pqgYJ6jGBO9bUlIpEs4McBydDxWpB6
         aSPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1772720811; x=1773325611;
        h=content-transfer-encoding:subject:from:cc:to:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=42xzFN2p7qVpdAlPJqe9M4dokLnyMHGRhUifyOaeO0I=;
        b=aBehddIYivOlKd54wmFHsPPDvNptMOwQEQ7saFPj29uWRhVITdhHCCijMvvoWWADgF
         7mhVF6x3rzdjtUgvHGDaktFBoYijM0fKZ35e0FKYRwoSnrBC+7V7GQzLT79GX2sI8C8e
         DEYDioXcl79iNE8d6rxAtIEKwc5wS6P7WL2STzi5KqHIWE8LYqOauOvbySj54pwDjG9I
         GlR7OY5Nm4tAUiN+8Lt1fRyqebYOlegEKC/1aNibusrzQ7IGIX1OhTX2F6Lz/GKjGK6j
         i0SG0gMnUFTp+USK7jjQ36jOI3F0dg6pHn1233nJJZUvMbetLSt/kU+aVXeqlA7GkIvr
         tYWA==
X-Gm-Message-State: AOJu0YwBmPWH4U6Fb86CgL3868+r+Ng7yibSvrC3soFhDVREp6YJOMqH
	wBE32xZWVGTuMJ1GTPw83D/sxClXLXeKUzU49rbOGtP3ef41B3pq9kRh
X-Gm-Gg: ATEYQzwmv1PXjwslNo++36uEFhs5BHT9Oek7rA9iUq/WyvktyF+jB84OYYpO+f0f36N
	lUm62J3k4qZz7AQEm2BQdE2nwyYnlsFAgH7p4xEF33yukr+HjD093dAE2vT8T0t/urcdQUWwNp+
	9YOHHaMNFt0JNxigwpIMhB58d33tc0bhmWBorfOzfCjFYatMpkXcKaucmtyxzRbZpb/EoW6GmLf
	zDmSoPaFiLMhbJ4L1obNj94cqsqcUfwNAxZaOCDeDS6FPyOrTdRVFva9V5T9429hctmbw+AppXD
	EYWv2hSDwsjJeYVfKE+HA5JymshU9FRAhlU3Q8ILks8LFfSlcecSOFcknIXb2pQZd2MsDiqYg+R
	8Y9FJAsEICztTlSuERYZsxK9pkL5lwltrIOxAxIyqrXmfRLA7xsCb3pd04lygSS8aMJix5RzQIi
	R4J+kWJ44UbRkkazGnKCKePUhkxdNcl1a0lK848831nqMqWVJbC1ftxrkELoDW9uQP9qCBYnY2
X-Received: by 2002:a05:600c:c166:b0:483:7783:5382 with SMTP id 5b1f17b1804b1-485198a8c3cmr95821565e9.27.1772720811165;
        Thu, 05 Mar 2026 06:26:51 -0800 (PST)
Received: from [192.168.1.199] ([197.211.52.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4851fad2812sm72302035e9.1.2026.03.05.06.26.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 05 Mar 2026 06:26:50 -0800 (PST)
Message-ID: <47d09438-b732-4bce-ad8b-4069e26ba933@gmail.com>
Date: Thu, 5 Mar 2026 15:26:48 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: avagin@gmail.com
Cc: criu@lists.linux.dev
From: Ojo Boluwatife Fiyinfoluwa <boluwatifehonour@gmail.com>
Subject: My Interest In Optimize COW Memory Project (GSoC 2026)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Andrei 👋,

My name is Fiyinfoluwa and I am interested in applying for the "Optimize 
COW Memory Dumping" GSoC 2026 project with CRIU.

I have already set up the development environment on Ubuntu 24.04, built 
CRIU v4.2 from source on the criu-dev branch, and successfully performed 
checkpoint/restore of a basic process.

As the ideas page recommended, I have started studying the two 
referenced code locations in criu/mem.c — the COW VMA preparation at 
line 878 and the private VMA content restore at line 1219 — to 
understand how CRIU currently handles COW memory during dump and restore.

I have a background in C and Linux systems programming which I believe 
is relevant to this project given the memory management internals involved.

Before I start drafting my proposal I have a few questions:

1. Is this project still available for GSoC 2026?
2. When you say the project aims to avoid dumping duplicate COW pages, 
is the approach to detect shared pages at dump time using something like 
/proc/kpageflags, or is there a different mechanism you have in mind?
3. Are there existing discussions or prior attempts I should study 
before proposing an approach?
4. Would you be open to reviewing a draft proposal before the March 31st 
deadline?

Thank you for your time.

Fiyinfoluwa
GitHub: https://github.com/fiyinfoluwa001
