Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C802627EC
	for <criu@lists.linux.dev>; Thu, 19 Jun 2025 08:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.221.53
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1750322196; cv=none; b=plBTd1RjyUAPWsD1dpHURTuNSI9/IyGZx1j1tItgnNBaL7Dj/hQASrdZ+DhlVunvh90V2rOTOpg/2OD/U4PzCl2BfYqiq0nb+zdBI9VqUfGNamEGp/GmCrfNhqKazQZ/CU6qR3+QluU2jKVJ8cflPppAJuw4Q+UmhK6jRvlGM0I=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1750322196; c=relaxed/simple;
	bh=wgcH/GySt2MYMbVUuR2e61SKW56eJ9dWg6q+Y+l+/Xo=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=pPB5u2uZL9KTZ2h7HIyHDUV7rSwrhxIAvKaEtJBCV4AJbPVdgOhfzpSAxZvQEzRRK5MD0FL9P+UN8j/4MrNLLQQIzP6O8T9nuH9ck0b8Ph9RJY0G+E70MM3sk85GvCaM2c0uyVQro7XFgB10Un3ccjkZa2t5fW9Mqeo+IcdQ0ps=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=TxD5ZSfr; arc=none smtp.client-ip=209.85.221.53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="TxD5ZSfr"
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-3a507e88b0aso463086f8f.1
        for <criu@lists.linux.dev>; Thu, 19 Jun 2025 01:36:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1750322192; x=1750926992; darn=lists.linux.dev;
        h=content-transfer-encoding:in-reply-to:from:content-language
         :references:to:subject:user-agent:mime-version:date:message-id:from
         :to:cc:subject:date:message-id:reply-to;
        bh=Syb0q0/A4ghuCpZQi7eOzYVAhqO6WG0YlDRRqFFWvGI=;
        b=TxD5ZSfrKwb4SH11s3a1G4pg0G73xTl8sT+6mjz7MBE/BpwYfiw3MiBHRCyR10lnYn
         TnV42qS9tVvXdwXGaeVpo0GPnlePdoI5ohOisWnGEVxQs9t49CFlvnOd5jxHBE+uQVzc
         PMwfb0mGmRPcM6oe/dLdURnJPALV0GYqFonC1G/Vq+7kPri8/bKqh7sKhwm3epfeZPmX
         oYu/U7IHkBfjEWCwhDdKxv7SvXADIRbj6CbFRdOoOQkvVhNhTjngx6kjbvsaIDG5/wSW
         rHub7qXukWV8blwwCCxFHwax+imLgXZTy/kmabuzA4QeqNzv2fdU0TQ6vdDAVbma6HxT
         7vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1750322192; x=1750926992;
        h=content-transfer-encoding:in-reply-to:from:content-language
         :references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=Syb0q0/A4ghuCpZQi7eOzYVAhqO6WG0YlDRRqFFWvGI=;
        b=eaEwWQzc2uh9430A/bDzJjirwt5pALYodtwhmggWPkp5wDSxJtHXV53rJm+sKrknsQ
         R8nZXIvjnkc/JAN3GWr94bGmx0TRDDUIRzV2LeEAiOKvDfrmb00q5RhPDB0dTwqkmdbJ
         hhU6gjK7sIKhYV5grWIFTAtobzCzJQFoy/oq/+iKZJHRGEn6Gu0x7ZwIZNWf9ff1ZLxe
         EL3yCln4FlLX2ts7eb8cXzBy4HWo8XQMMFB4YKfTAej6gFB2RCKYaUOmw2z0gwRbJwod
         vPl0JCtBjMtQdsR/e0AMbLzawmMOlrQsXQVJYzica7vvIF35jOxFO8A35014CA7NPrtX
         S66Q==
X-Forwarded-Encrypted: i=1; AJvYcCWq9BzsPrT4pOns5SjyVNJ06+dJXp/TkuxEya7D9mnlDv/I2ihFbMFrZWiOYR1w5HTAeNSR@lists.linux.dev
X-Gm-Message-State: AOJu0Yz+RuwVcf/AjjHS0yZKyIG6s2fxXfPEd51RCg7qNEjkmUrqstls
	IQPZKSQ7b9NHxYeNKV4tsbgyUEAb3973z0TuonsqPZoVMdyjz5ZV9WQoaHqTn5/n
X-Gm-Gg: ASbGncvko/qyZgykTzBDzpYpkl65lNIE9N7VoFI9tMXzVCWWq12ZgaLVqoD7AABD9QY
	NtvBnAcZK9RI+g7GJ5PkU+aqtUBTAb+RBnt7Z7t9qdXpYF4dPy+mS5lWQ0Ayd2lPGrqDH0X6tR3
	2kRoyITwdy2fGORUmWU2INyiAZA3Gi2fVJid0WXZhQQc2+RIWgDITvRg82zGosGEfSO7koxa7HU
	c7Cea+IHq2Tk6hMP+vCkzCUUTgFkK6SN822uIVkFL77SiHe2En7NNs2YMd6knNot3QIGdiY/Uud
	yYdAa6L7U8xd4Bbg36mpAI3XZWbfV/0K2NcjMaapa3Iqi6ROZhPCpDNC9aD6AJUWRO8TqjPtDdK
	meWHKUWno8AIr+7zDfmO84ypgzVkHEtVax70ghw3PmtiL
X-Google-Smtp-Source: AGHT+IFOokxAlU1LxElyxYU9ydlK0bKBHU6uDHhbDFSdpTPGeY+YlQcsgKALwmyKObdolZdRWBohJg==
X-Received: by 2002:a05:6000:2507:b0:3a4:f644:95f0 with SMTP id ffacd0b85a97d-3a572e5730fmr16915173f8f.54.1750322192266;
        Thu, 19 Jun 2025 01:36:32 -0700 (PDT)
Received: from [10.200.17.104] (thom-firewall-nat-pool-1.eng.ox.ac.uk. [163.1.223.175])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-3a568b5bfefsm18503185f8f.88.2025.06.19.01.36.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 19 Jun 2025 01:36:31 -0700 (PDT)
Message-ID: <79e3b655-b856-42f1-8dfa-988512fbf18b@gmail.com>
Date: Thu, 19 Jun 2025 09:36:27 +0100
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Optimizing C/R Image Format for Kubernetes
To: Andrei Vagin <avagin@gmail.com>, criu@lists.linux.dev,
 Adrian Reber <areber@redhat.com>
References: <CANaxB-wB6GR1mNZb02uK49c-q_Kx4uO5i92gE81iSt9ort_GEQ@mail.gmail.com>
Content-Language: en-US
From: Radostin Stoyanov <rstoyanov1@gmail.com>
In-Reply-To: <CANaxB-wB6GR1mNZb02uK49c-q_Kx4uO5i92gE81iSt9ort_GEQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Andrei,

Thank you for investing! I like the idea about "Directly Accessible CRIU 
Images". This was also one of the reasons we chose to implement 
encryption support directly within the checkpoint/restore operations in 
CRIU, rather than encrypting the tar archives. Enabling support for 
encryption is an important requirement for the checkpoint/restore 
functionality in Kubernetes. I will rebase my patches on the criu-dev 
branch and open a pull request.

Best wishes,
Radostin


On 19/06/2025 00:58, Andrei Vagin wrote:
> Hi everyone,
>
> I've been spending the last few days diving into checkpoint/restore
> (C/R) within Kubernetes, specifically focusing on the restore process
> and the current image format.
>
> I found the current container image format to be suboptimal. I've
> examined containerd, and I suspect CRI-O has similar issues.
> Essentially, it's a container image that encapsulates a
> checkpoint-restore archive. Each container start requires multiple
> unpacking steps:
> * Extracting the C/R archive: This yields two tar archives—one for the
>    filesystem delta and another for CRIU images.
> * Applying the filesystem delta: We need to mount the container's root
>    filesystem, then extract and apply this delta.
> * Restoring the container: Finally, we extract the CRIU images and
>    proceed with the restore.
>
> I believe this format, with its nested tar archives, leads to a
> significant amount of time wasted on unpacking, which directly impacts
> performance.
>
> With the growing interest in using C/R to optimize application startup
> time. I've run some experiments. My findings indicate that the current
> image format significantly reduces the benefits of C/R, and in many
> cases, restoring a container from these images is actually slower than
> starting it from scratch.
>
> Here's my vision for an ideal image format for C/R-ed containers:
> * Filesystem Delta as an Overlay Layer: The filesystem delta should be
>    treated just like any other container image delta. This means it would
>    be specified as one of the overlay layers when a container is mounted.
> * Directly Accessible CRIU Images: Once an image is pulled locally, the
>    CRIU images should not be bundled in a tar archive. Instead, they
>    should be placed directly in a directory, allowing CRIU to use them
>    immediately without any extra extraction steps.
>
> Thanks,
> Andrei
