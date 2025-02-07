Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F171DC9B4
	for <criu@lists.linux.dev>; Fri,  7 Feb 2025 12:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.180
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1738930643; cv=none; b=FCixbI60nmAku3OzJewFffzCAayw7gKlU3OUzO7l84k9URSJEHK2hG8MH4HAYK42SMSYWaDDh93AZTgeKtSkwhbeGZphStHMTXIntcyvjhCfThCX6yaYU1ig1QuPqsNbA+epyhOUnYpGjdB5vYF//8bSo45MpmqsC5GcnrY18Lc=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1738930643; c=relaxed/simple;
	bh=fZEcvJf9tEyNE/CUa/YWvWOEzwQSLMlDiM4f7JlX5Dg=;
	h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type; b=ZEqh326rtJIziz3/Kd8mstTtMhZCX7RM1isZUPwAJqGR351Bu3HSHb4EEEvWGq+E2JjUC8Jom5EBUcRuS8qXOz8NZtzlfDH53l2n4HMUYd57isZw62E8SecWnqUtRabvVElR5+vZ4SrXcf8QBgCLAfqDjLLaUDZAK4bLbl5bxWk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org; spf=pass smtp.mailfrom=linaro.org; dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.b=PXZc56qr; arc=none smtp.client-ip=209.85.214.180
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.b="PXZc56qr"
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-21f464b9a27so25431855ad.1
        for <criu@lists.linux.dev>; Fri, 07 Feb 2025 04:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1738930641; x=1739535441; darn=lists.linux.dev;
        h=content-transfer-encoding:in-reply-to:organization:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to;
        bh=ByzR5ticmSeMb87c75sh8IKx64oNxkmH/aG9AU168Ao=;
        b=PXZc56qrU+s5GCSvAswL27c4jA7BY9dJe8HV97D+9P8l2EEUh2ZRIN5llPpSnsnc0K
         PrzG45UyPgmereda/kXZbBlaBjG9XL5Ugu49+c4x0DbPtF+OCbqM5vsg/ZOm12Go0iUr
         YPEq3du2Ou8kPmYPWOahZ8udYcStQcYKMXsntm/xqLy8oJHv/sTd3QYGIDLDesgoGTXn
         il6zrlLcYcv8aC83x19aqXPWJaWex/I0dZD6ZG0cB1ZYVHhg2PlKh1DNCM3lk+CcsFS3
         OPAQ6d7ZJIYQcTkxLRavVBYDTPAE7AI7K6D6k/rKUr6D16KL6lfqWvbons46GoxYM1VU
         z8Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1738930641; x=1739535441;
        h=content-transfer-encoding:in-reply-to:organization:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=ByzR5ticmSeMb87c75sh8IKx64oNxkmH/aG9AU168Ao=;
        b=LZNXuFMH/1rmYhtqyplddy4Vve5jTjrXWusXpWWx94d5qBFLo6rgt3HG3ghmNoozHf
         /SYUKA24XmA1Zg6W0GZfeV9UZvoJj7ttzdXPx3pe+plYXsuq8/KzSppdbxeAGmMrmhMC
         1tsufgIGcFQ7xXJ12vYeWUu/1HACDQ/Jl4hrQ8eRFp3opCxF+VOx4bUItrbhUug8uoK2
         xyzpHUzfzgCXp+vlAX8Vc3mnAo06fFI1KW8BdaCps1Vb7lq8sEwXXtAvhNWUW8P+4EgK
         LZ+QVTDuDc9+7WKqmj7JHYv53XlLm/cc29/kXlUMI87NK/OnbANqU2rHwIlZpHCWgE3M
         cKUQ==
X-Forwarded-Encrypted: i=1; AJvYcCVWbL/ka0DRwtW1nBBiAyHptl8lzZI4MI9B1aSArYdVRe2A3hBeJdwx3MFqIFVbfhg3JBC0@lists.linux.dev
X-Gm-Message-State: AOJu0Yz4EQq2gCxrlXi7uksLSQ7UxfkKufbHsy8AXg4qrDuprqLLxuej
	7+Kq8UJidroiWjhNL2AIqf17uHYEd09M/3KrVF2xf6YsQbq+Fn26N0qyp5IQHQA=
X-Gm-Gg: ASbGnctKEjYQ1pbA0sDRb4gINIQKrx6Hkd79HiGYJwjAWpnRfpCrkqGuppX+wGcQKRS
	tGC1D9I/JpnbqzjzSks7CeG2NrHdQ3K6CvCx6bP33Mo/V1CtgT61BfE5scWL7ohNRawJ7NxIKSq
	1+NvgHfY7Lwe8mlXpnwGt2VLxWQF8l1OEW584ULrinWbiN6IAiaCreGDlnilsZu4Fs/QLfioC/E
	KoRrrCBfJqD0s3TLnmfl4+E+4Skgbys6Unv1KhnNlVThJcnNUNaArGTFDOuwoH8PsO0ZyKYdTbz
	RpHwIJLJBOa9OKKZjDu08LszuBimzmJp/sL1PXGoeG7DJkEJyjkl5uvGdmgArrgdhM7VDRcDFuQ
	wqUgoaZ5SealpAgAgZQ==
X-Google-Smtp-Source: AGHT+IGBzvubZIzKJLBiZqEpILa/h8EV/jgyCinCzap3TGDsau680ceswqki+v48O0VT1YBP8MgWRA==
X-Received: by 2002:a05:6a20:6f09:b0:1e1:9fef:e974 with SMTP id adf61e73a8af0-1ee03a8ea05mr6793162637.24.1738930640536;
        Fri, 07 Feb 2025 04:17:20 -0800 (PST)
Received: from ?IPV6:2804:1b3:a7c2:c933:b09d:c14e:5880:90d6? ([2804:1b3:a7c2:c933:b09d:c14e:5880:90d6])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ad51ae35a55sm2949336a12.0.2025.02.07.04.17.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 07 Feb 2025 04:17:19 -0800 (PST)
Message-ID: <7c7d4da7-2bfa-449f-8a42-58b5eea9cff2@linaro.org>
Date: Fri, 7 Feb 2025 09:17:16 -0300
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/8] Add support for memory sealing
From: Adhemerval Zanella Netto <adhemerval.zanella@linaro.org>
To: Andrei Vagin <avagin@google.com>
Cc: Aleksandr Mikhalitsyn <aleksandr.mikhalitsyn@canonical.com>,
 =?UTF-8?Q?Cristian_Rodr=C3=ADguez?= <cristian@rodriguez.im>,
 Florian Weimer <fweimer@redhat.com>, libc-alpha@sourceware.org,
 Jeff Xu <jeffxu@google.com>, "H . J . Lu" <hjl.tools@gmail.com>,
 rppt@kernel.org, 0x7f454c46@gmail.com, criu@lists.linux.dev
References: <87zfj2j47n.fsf@oldenburg.str.redhat.com>
 <15cf9325-aba9-4bd8-a297-e5a0b0349e1c@linaro.org>
 <87ed0ej1cl.fsf@oldenburg.str.redhat.com>
 <6cda841a-e6d3-40e7-a2c7-9fdffa193909@linaro.org>
 <878qqmizqh.fsf@oldenburg.str.redhat.com>
 <CAPBLoAdrB9Hu=R25BTMj-sPJ_-xO3rX0bO6AhDGy6J_nHsOaBw@mail.gmail.com>
 <Z6R9zDo2TZBHA4fs@google.com>
 <d7220fff-913f-4fa5-9474-299916676d37@linaro.org>
 <CAEivzxcUJkxqt2oDZ8jZsDhmm=6G18G5F+8Gdde_CR6w8TQpKQ@mail.gmail.com>
 <b7d4a2c8-70da-4eaa-8905-4def3eacae37@linaro.org>
 <Z6VYI9JMIk1h_Jx4@google.com>
 <2d8c8b49-030c-43f7-9c2e-3e56c74243c4@linaro.org>
Content-Language: en-US
Organization: Linaro
In-Reply-To: <2d8c8b49-030c-43f7-9c2e-3e56c74243c4@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 07/02/25 09:10, Adhemerval Zanella Netto wrote:
> 
> 
> On 06/02/25 21:47, Andrei Vagin wrote:
>> On Thu, Feb 06, 2025 at 04:47:32PM -0300, Adhemerval Zanella Netto wrote:
>>>
>>>
>>> On 06/02/25 15:03, Aleksandr Mikhalitsyn wrote:
>>>> On Thu, Feb 6, 2025 at 3:25 PM Adhemerval Zanella Netto
>>>> <adhemerval.zanella@linaro.org> wrote:
>>>>>
>>>>>
>>>>>
>>>>> On 06/02/25 06:15, Andrei Vagin wrote:
>>>>>> On Mon, Feb 03, 2025 at 11:11:56PM -0300, Cristian Rodríguez wrote:
>>>>>>> On Mon, Feb 3, 2025 at 4:40 PM Florian Weimer <fweimer@redhat.com> wrote:
>>>>>>>>
>>>>>>>> * Adhemerval Zanella Netto:
>>>>>>>>
>>>>>>>>>> CRIU needs to be able to unmap everything that was initially loaded by
>>>>>>>>>> the kernel and glibc.  This will stop working if we use mseal for glibc
>>>>>>>>>> itself.
>>>>>>>>>
>>>>>>>>> So in this case the easiest way it to filter of mseal (with seccomp or
>>>>>>>>> something related) and disable sealing.  I don't have a easy solution.
>>>>>>>>
>>>>>>>> Please test with CRIU and trace and find a way to make them work again
>>>>>>>> if they are broken.
>>>>>>>
>>>>>>> that is a kernel problem afaik..
>>>>>>
>>>>>> Could you please provide more details on why you think that is the
>>>>>> kernel issue?
>>>>>>
>>>>>> btw: this reminds me another discussion about mseal on lkml:
>>>>>> https://lore.kernel.org/lkml/htdv44tqzi4jl2b7dwutsdwnh4tgrxq6xdvumi5wwu3hnh7sgw@tfwlal74ukx6/
>>>>>>
>>>>>>> .why libc has to care about this limitation ?
>>>>>>
>>>>>> CRIU has worked with glibc for many years... It's not just about CRIU;
>>>>>> other projects, such as gVisor and UML, are also likely to be affected.
>>>>>
>>>>> The current proposal is a opt-in feature, but also without a way to disable it
>>>>> (similar to how RELRO is enableD).
>>>>>
>>>>> I don't have much experience on how CRIU or gVisor works internally, but if
>>>>> any requires to change any metadata (munmap, mprotect) of the PT_LOAD elf
>>>>> segments after startup this basically defeats the whole idea of the memory
>>>>> sealing hardening.
>>>>>
>>>>> I don't see a way to support both semantics without some extra kernel support,
>>>>> where either you can mark some process with extra credentials to do the
>>>>> required VMA operations (like process_madvise, etc.) or disable sealing during
>>>>> the snapshot.
>>>>>
>>>>> The mseal usage idea was primarily for program loaders, similar to how
>>>>> mimmutable for OpenBSD; but it seems that some programs also intend to
>>>>> use the syscall directly for some internal hardening (like Chrome). How
>>>>> CRIU/gVisor would handle such scenarios?
>>>>
>>>> Dear friends,
>>>>
>>>> I've quickly read a patchset [PATCH v8 0/8] Add support for memory
>>>> sealing (https://sourceware.org/pipermail/libc-alpha/2025-January/164361.html)
>>>> and noticed that on
>>>> https://sourceware.org/pipermail/libc-alpha/2025-January/164368.html
>>>> it's said:
>>>>> The GNU_PROPERTY_MEMORY_SEAL enforcement depends on whether the kernel
>>>>> supports the mseal syscall and how glibc is configured.  On the default
>>>>> configuration that aims to support older kernel releases, the memory
>>>>> sealing attribute is taken as a hint. If glibc is configured with a
>>>>> minimum kernel of 6.10, where mseal is implied to be supported,
>>>>> sealing is enforced.
>>>>
>>>> => if I understand it right, it makes memory sealing to be enabled by
>>>> default if the kernel supports it even without a linker flag, right?
>>>>
>>>> I don't really understand what "glibc is configured with a minimum
>>>> kernel of 6.10" means from the user perspective.
>>>> I'm not very familiar with glibc internals, so can somebody put some
>>>> light on this, please?
>>>
>>> On glibc has a minimum support kernel version of 3.2; but some 
>>> architectures override it (either because the ABI was added in newer
>>> versions, or due some other reason).
>>>
>>> We also have an option on where you can build glibc assuming it will
>>> always run on a specific kernel version (--enable-kernel=x.y.z).  On 
>>> previous releases we enforced by checking the kernel version at loading
>>> time, but currently glibc only uses to assume that certain syscall are 
>>> always present (so there is no need to use fallbacks or handle ENOSYS).
>>>
>>> So if you build glibc with --enable-kernel=6.10 it means that mseal
>>> is expected to be always usable, ENOSYS is not possible, and thus any
>>> syscall failure is expected to be an error (assuming that we are passing 
>>> valid arguments).
>>>
>>> If --enable-kernel is not used, it means that glibc can run on a kernel 
>>> without mseal, and thus memory sealing can not be applied (we still might 
>>> enforce it, but I think since we do have a way to enforce with  
>>> --enable-kernel there is no urgent need for it).
>>>
>>> In any case, memory sealing will be only applied in the presence
>>> of GNU_PROPERTY_MEMORY_SEAL.
>>
>> But this flag is considered for a binary and its libraries separately.
>> If libc is compiled with GNU_PROPERTY_MEMORY_SEAL, all binaries that
>> load this libc will have sealed mappings, regardless of whether the
>> binary itself has the flag or not.
>>
>> I compiled glibc with the patches and performed a simple experiment:
>>
>> ```
>> [root@bc2868439161 install]# cat test.c
>> int main() {
>> 	return 0;
>> }
>> [root@bc2868439161 install]# gcc -Wl,-dynamic-linker,/mnt/glibc/install/lib/ld-linux-x86-64.so.2 -Wl,-z,nomemory-seal test.c
>> [root@bc2868439161 install]# strace -e mseal,openat,mmap ./a.out
>> mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fda54b59000
>> mseal(0x7fda54b59000, 8192, 0)          = 0
>> openat(AT_FDCWD, "/mnt/glibc/install/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
>> mmap(NULL, 2001, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7fda54b58000
>> openat(AT_FDCWD, "/mnt/glibc/install/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
>> mmap(NULL, 1998928, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fda5496f000
>> mmap(0x7fda54ace000, 483328, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15f000) = 0x7fda54ace000
>> mmap(0x7fda54b44000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d5000) = 0x7fda54b44000
>> mmap(0x7fda54b4a000, 53328, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fda54b4a000
>> mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fda5496c000
>> mseal(0x7fda5496c000, 12288, 0)         = 0
>> mseal(0x7fda5496f000, 1998928, 0)       = 0
>> mseal(0x7fda54b61000, 163665, 0)        = 0
>> mseal(0x7fda54b89000, 45544, 0)         = 0
>> mseal(0x7fda54b95000, 13096, 0)         = 0
>> +++ exited with 0 +++
>> ```
>>
>> The test binary was compiled without the GNU_PROPERTY_MEMORY_SEAL flag.
>> However, we can see that all glibc mappings have been sealed. The
>> initial mapping is sealed even before libc.so is loaded, likely because
>> ld.so also has the GNU_PROPERTY_MEMORY_SEAL flag.
> 
> Yes, this is controlled by a new configure flags [1], which is enabled by
> default.  With --disable-default-memory-seal you can disable sealing for
> glibc itself.
> 
> [1] https://patchwork.sourceware.org/project/glibc/patch/20250129172550.1119706-8-adhemerval.zanella@linaro.org/
> 
>>
>> For operation, CRIU needs to be able to unmap all its mappings, which is
>> essential for restoring process address spaces.  This means we need to
>> compile CRIU so that its process doesn't have any sealed mappings.
>>
>> The same requirement applies to gVisor and UML, which both use stub
>> processes to manage guest address spaces.  Basically, the main process
>> forks a new process, unmaps all existing mappings in the forked process,
>> and then populates it with guest mappings.
> 
> The main problem here is memory sealing idea is hardening mechanism to prevent
> exactly this kind of operation.  And this does not help also if the program
> uses mseal directly, like Chrome and maybe other intends to do. How do intend
> to work with these scenarios?
> 
> On previous iterations of this patch I have a tunable to disable sealing,
> where GNU_PROPERTY_MEMORY_SEAL is simple ignored.  I removed because this
> is way a bypass the security hardening, and it also does help on fork case.
> 
> I still think we need some kernel help here, where a process can configure
> itself (with a prctl or something related) to make a fork() process not
> inherit the sealing bit to proper fix it without making this hardening
> a opt-out feature (which I defeats the whole idea).  
> 
> Ideally it would require a new clone flag, and most likely a new fork symbol,
> to avoid concurrent issues (where multiple thread sets a global state).

I am assuming here that restore can happen at any time, in a API like manner
(I am not sure if I understand how CRIU/UMP/gVisor works in all cases).

If the idea is to just have a wrapper binary that is linked against a glibc
to just do the restore maybe a simple solution like filtering mseal syscall
(so it act a noop) might work better.
