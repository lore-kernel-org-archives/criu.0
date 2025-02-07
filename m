Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3391DF240
	for <criu@lists.linux.dev>; Fri,  7 Feb 2025 12:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.54
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1738930266; cv=none; b=bga02vuPP6w/kTTa9QZMQXuuH9WTwM1D84VvJTSmoazMdaGBVDPyaIkZIB/zHf6g2hMoB7C1rra7IuhZQXn4QV05rOl3YhUoNPQxslnpclxLkhDinCgxNVIPlhalvgn1GyE9KJOHJDoj3AK1z5I1sI9RHeKwVDOIO1oN+Ai1WUA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1738930266; c=relaxed/simple;
	bh=KQXDi7SmybaVE9incwB/TLeDJ7Bz7W5lcgPJ9TFXQtI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=SPEpIXC4b62gX3hxRQgapAjCXWo/wgNM0E/RcNYeitekvcd/iZpFfGBZcYfpALI3dksm+chX6iFYc0iiWrwsurmNVZwpj4eeD2E6ro1oiFscFM7z/rmUtbiUupSYvUBJhUCHoshRf1oTSeiYsCSmzmGEN620E7RT/W5+aYHJH74=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org; spf=pass smtp.mailfrom=linaro.org; dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.b=j/X6e02o; arc=none smtp.client-ip=209.85.216.54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.b="j/X6e02o"
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-2f9bac7699aso2859100a91.1
        for <criu@lists.linux.dev>; Fri, 07 Feb 2025 04:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1738930262; x=1739535062; darn=lists.linux.dev;
        h=content-transfer-encoding:in-reply-to:organization:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to;
        bh=FcRyBtRKtT1xEvtml/K9xI2wF9ruAkI1ifEMshEpvFs=;
        b=j/X6e02oHP4agDPks8KJPEPz6+9nVct8iTO99G/CzNxl141/zaSWqS+QcMqDBBPM+6
         6EV10LVHKZTyGChD0GV+tnU6mU5myo+aKU7W9csCBo0PQezep4yS2i0irJN3JGfu+7Dp
         jCB7AHRqOmYFGUxlOM7jGFwgoJ8jlAWAGTIRcUUNnyF8/s9r8PT8wc2ENwHVyThnfRPR
         EOqXxpq7nFzgsHS4P04lkBExSSZ5UJcEZKYsBr0rqs6E7CPembJ/6lvDUWuVQqxGor2w
         fwwX+IHsvIqKTl4nKNmFA+fcQCNvi0gLR9ytEER/ZO6Dcohv1Oo/JltK5jWd9O1SmnKo
         KqCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1738930262; x=1739535062;
        h=content-transfer-encoding:in-reply-to:organization:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=FcRyBtRKtT1xEvtml/K9xI2wF9ruAkI1ifEMshEpvFs=;
        b=P6BfwqldCUAXQMQb8qUks3IUdgPBEMTutrzj1RxsWhxPyKvr9immDtyt/cIHC8zAWc
         q4TGaJ0lYJg3pVthLmVO4vCHQiAAczjT62SoOcWw+iNaTuT8+5CyjNfkna2D60gdtfCS
         wFHWuXOGUJNvUZv0EP7uidjMEpxmRsCGrsg6M1U/d1VAdX3OGOYIPPHfjDuiodmAK0Pf
         56oOnd+bld0cWVQjuM+7qdeGZ4DUHSN0f+hhXQAcSb6exJkwRZ5WhwtZM3359UcqG+o3
         Qx5pqVMbAwsY2QLmqVC5kkp6djb7D9Y91ot5gYR0eEH6/h2BoI36a0WK/sCrO2iRne6F
         FILw==
X-Forwarded-Encrypted: i=1; AJvYcCW4MWCZzuvzUVUC2/PGLrIwMifX1e7aE/ewecEATmuDhjWq/bqoTJbFDVfUFm01AeLwnRC3@lists.linux.dev
X-Gm-Message-State: AOJu0YyoaCaBYg6B+PmKAgGZSl96VdsLJrxqwxHa6z36a7Lu2cIFntBq
	e1oNKLarxU0dt1KMBhfMe+2Xv2V7prziqEdmjIeVFZWk25nMcAf9lbyWNQacSyM=
X-Gm-Gg: ASbGncuXQIgm2q94FUVyVcC7ZlnxA3IoUKoaFckClSyDFtMxRy+AvA2F1tgeTjpl3hK
	N5mY2FhkDUHmH1UbAg8jFDJ7oMUztyfCybxsWiiDUyz/R8ZwaVo4b25slfJ2DD3dQr9AwMVS5pM
	ZN6odrmGsuKMjxT/6J57eTRh6wNA/kCWU8H4zXwjYpS/1F92M6CUTr6V0eZTEIKVDTfW9Y9BsCs
	LtVS+a31g0CIuUPItQZxCYIVIkSPtepuNK6QAxw5sOwhiK1tNCz4H5QIFTV0DpzIp7d3du1ywr1
	tnVD1A7R+0aO0c/GmQ/tm0Q4bNu3Nr1U4/Cg9jcPu7y7+BpDzPWeR8yuIRyxwz/ruGLr4//77pa
	2r2/M2TqkRb4Ihup6Jw==
X-Google-Smtp-Source: AGHT+IEoKvQ+6oJuvQRwl6Oht238gzHR0kyrLdefT8h/CuLIllgNeB0nKhAO2M4Hcku0HYJa6x9hjw==
X-Received: by 2002:a17:90b:4b:b0:2f4:47fc:7f18 with SMTP id 98e67ed59e1d1-2fa2406b9aemr4856548a91.10.1738930262122;
        Fri, 07 Feb 2025 04:11:02 -0800 (PST)
Received: from ?IPV6:2804:1b3:a7c2:c933:b09d:c14e:5880:90d6? ([2804:1b3:a7c2:c933:b09d:c14e:5880:90d6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-2fa09a46534sm3209957a91.21.2025.02.07.04.10.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 07 Feb 2025 04:11:01 -0800 (PST)
Message-ID: <2d8c8b49-030c-43f7-9c2e-3e56c74243c4@linaro.org>
Date: Fri, 7 Feb 2025 09:10:58 -0300
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/8] Add support for memory sealing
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
Content-Language: en-US
From: Adhemerval Zanella Netto <adhemerval.zanella@linaro.org>
Organization: Linaro
In-Reply-To: <Z6VYI9JMIk1h_Jx4@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 06/02/25 21:47, Andrei Vagin wrote:
> On Thu, Feb 06, 2025 at 04:47:32PM -0300, Adhemerval Zanella Netto wrote:
>>
>>
>> On 06/02/25 15:03, Aleksandr Mikhalitsyn wrote:
>>> On Thu, Feb 6, 2025 at 3:25 PM Adhemerval Zanella Netto
>>> <adhemerval.zanella@linaro.org> wrote:
>>>>
>>>>
>>>>
>>>> On 06/02/25 06:15, Andrei Vagin wrote:
>>>>> On Mon, Feb 03, 2025 at 11:11:56PM -0300, Cristian Rodríguez wrote:
>>>>>> On Mon, Feb 3, 2025 at 4:40 PM Florian Weimer <fweimer@redhat.com> wrote:
>>>>>>>
>>>>>>> * Adhemerval Zanella Netto:
>>>>>>>
>>>>>>>>> CRIU needs to be able to unmap everything that was initially loaded by
>>>>>>>>> the kernel and glibc.  This will stop working if we use mseal for glibc
>>>>>>>>> itself.
>>>>>>>>
>>>>>>>> So in this case the easiest way it to filter of mseal (with seccomp or
>>>>>>>> something related) and disable sealing.  I don't have a easy solution.
>>>>>>>
>>>>>>> Please test with CRIU and trace and find a way to make them work again
>>>>>>> if they are broken.
>>>>>>
>>>>>> that is a kernel problem afaik..
>>>>>
>>>>> Could you please provide more details on why you think that is the
>>>>> kernel issue?
>>>>>
>>>>> btw: this reminds me another discussion about mseal on lkml:
>>>>> https://lore.kernel.org/lkml/htdv44tqzi4jl2b7dwutsdwnh4tgrxq6xdvumi5wwu3hnh7sgw@tfwlal74ukx6/
>>>>>
>>>>>> .why libc has to care about this limitation ?
>>>>>
>>>>> CRIU has worked with glibc for many years... It's not just about CRIU;
>>>>> other projects, such as gVisor and UML, are also likely to be affected.
>>>>
>>>> The current proposal is a opt-in feature, but also without a way to disable it
>>>> (similar to how RELRO is enableD).
>>>>
>>>> I don't have much experience on how CRIU or gVisor works internally, but if
>>>> any requires to change any metadata (munmap, mprotect) of the PT_LOAD elf
>>>> segments after startup this basically defeats the whole idea of the memory
>>>> sealing hardening.
>>>>
>>>> I don't see a way to support both semantics without some extra kernel support,
>>>> where either you can mark some process with extra credentials to do the
>>>> required VMA operations (like process_madvise, etc.) or disable sealing during
>>>> the snapshot.
>>>>
>>>> The mseal usage idea was primarily for program loaders, similar to how
>>>> mimmutable for OpenBSD; but it seems that some programs also intend to
>>>> use the syscall directly for some internal hardening (like Chrome). How
>>>> CRIU/gVisor would handle such scenarios?
>>>
>>> Dear friends,
>>>
>>> I've quickly read a patchset [PATCH v8 0/8] Add support for memory
>>> sealing (https://sourceware.org/pipermail/libc-alpha/2025-January/164361.html)
>>> and noticed that on
>>> https://sourceware.org/pipermail/libc-alpha/2025-January/164368.html
>>> it's said:
>>>> The GNU_PROPERTY_MEMORY_SEAL enforcement depends on whether the kernel
>>>> supports the mseal syscall and how glibc is configured.  On the default
>>>> configuration that aims to support older kernel releases, the memory
>>>> sealing attribute is taken as a hint. If glibc is configured with a
>>>> minimum kernel of 6.10, where mseal is implied to be supported,
>>>> sealing is enforced.
>>>
>>> => if I understand it right, it makes memory sealing to be enabled by
>>> default if the kernel supports it even without a linker flag, right?
>>>
>>> I don't really understand what "glibc is configured with a minimum
>>> kernel of 6.10" means from the user perspective.
>>> I'm not very familiar with glibc internals, so can somebody put some
>>> light on this, please?
>>
>> On glibc has a minimum support kernel version of 3.2; but some 
>> architectures override it (either because the ABI was added in newer
>> versions, or due some other reason).
>>
>> We also have an option on where you can build glibc assuming it will
>> always run on a specific kernel version (--enable-kernel=x.y.z).  On 
>> previous releases we enforced by checking the kernel version at loading
>> time, but currently glibc only uses to assume that certain syscall are 
>> always present (so there is no need to use fallbacks or handle ENOSYS).
>>
>> So if you build glibc with --enable-kernel=6.10 it means that mseal
>> is expected to be always usable, ENOSYS is not possible, and thus any
>> syscall failure is expected to be an error (assuming that we are passing 
>> valid arguments).
>>
>> If --enable-kernel is not used, it means that glibc can run on a kernel 
>> without mseal, and thus memory sealing can not be applied (we still might 
>> enforce it, but I think since we do have a way to enforce with  
>> --enable-kernel there is no urgent need for it).
>>
>> In any case, memory sealing will be only applied in the presence
>> of GNU_PROPERTY_MEMORY_SEAL.
> 
> But this flag is considered for a binary and its libraries separately.
> If libc is compiled with GNU_PROPERTY_MEMORY_SEAL, all binaries that
> load this libc will have sealed mappings, regardless of whether the
> binary itself has the flag or not.
> 
> I compiled glibc with the patches and performed a simple experiment:
> 
> ```
> [root@bc2868439161 install]# cat test.c
> int main() {
> 	return 0;
> }
> [root@bc2868439161 install]# gcc -Wl,-dynamic-linker,/mnt/glibc/install/lib/ld-linux-x86-64.so.2 -Wl,-z,nomemory-seal test.c
> [root@bc2868439161 install]# strace -e mseal,openat,mmap ./a.out
> mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fda54b59000
> mseal(0x7fda54b59000, 8192, 0)          = 0
> openat(AT_FDCWD, "/mnt/glibc/install/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
> mmap(NULL, 2001, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7fda54b58000
> openat(AT_FDCWD, "/mnt/glibc/install/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
> mmap(NULL, 1998928, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fda5496f000
> mmap(0x7fda54ace000, 483328, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15f000) = 0x7fda54ace000
> mmap(0x7fda54b44000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d5000) = 0x7fda54b44000
> mmap(0x7fda54b4a000, 53328, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fda54b4a000
> mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fda5496c000
> mseal(0x7fda5496c000, 12288, 0)         = 0
> mseal(0x7fda5496f000, 1998928, 0)       = 0
> mseal(0x7fda54b61000, 163665, 0)        = 0
> mseal(0x7fda54b89000, 45544, 0)         = 0
> mseal(0x7fda54b95000, 13096, 0)         = 0
> +++ exited with 0 +++
> ```
> 
> The test binary was compiled without the GNU_PROPERTY_MEMORY_SEAL flag.
> However, we can see that all glibc mappings have been sealed. The
> initial mapping is sealed even before libc.so is loaded, likely because
> ld.so also has the GNU_PROPERTY_MEMORY_SEAL flag.

Yes, this is controlled by a new configure flags [1], which is enabled by
default.  With --disable-default-memory-seal you can disable sealing for
glibc itself.

[1] https://patchwork.sourceware.org/project/glibc/patch/20250129172550.1119706-8-adhemerval.zanella@linaro.org/

> 
> For operation, CRIU needs to be able to unmap all its mappings, which is
> essential for restoring process address spaces.  This means we need to
> compile CRIU so that its process doesn't have any sealed mappings.
> 
> The same requirement applies to gVisor and UML, which both use stub
> processes to manage guest address spaces.  Basically, the main process
> forks a new process, unmaps all existing mappings in the forked process,
> and then populates it with guest mappings.

The main problem here is memory sealing idea is hardening mechanism to prevent
exactly this kind of operation.  And this does not help also if the program
uses mseal directly, like Chrome and maybe other intends to do. How do intend
to work with these scenarios?

On previous iterations of this patch I have a tunable to disable sealing,
where GNU_PROPERTY_MEMORY_SEAL is simple ignored.  I removed because this
is way a bypass the security hardening, and it also does help on fork case.

I still think we need some kernel help here, where a process can configure
itself (with a prctl or something related) to make a fork() process not
inherit the sealing bit to proper fix it without making this hardening
a opt-out feature (which I defeats the whole idea).  

Ideally it would require a new clone flag, and most likely a new fork symbol,
to avoid concurrent issues (where multiple thread sets a global state).

> 
>>
>>>
>>> I can't see how this can break the CRIU dump for us (I believe it
>>> shouldn't but still worth checking), but for CRIU restore it's
>>> definitely a problem
>>> and reminds me of the rseq()&CRIU story we had a few years ago. My
>>> current understanding is:
>>>
>>> *during CRIU restore*
>>> 0. somehow disable mseal for CRIU binary itself, to make sure that
>>> when CRIU do clone() we don't get any mappings sealed
>>> 1. restore all memory mappings of the restorable process without
>>> mseal() applied to them
>>> 2. at the later criu restore stage go over them and apply mseal()
>>>
>>> I have a bad feeling that I still miss something, but even step 0 is a
>>> problem right now if we go with the current approach from this
>>> patch series, isn't it?
>>
>> I am not familiar on how CRIU snapshot/restore is done, and how is
>> responsible to do each step. Is the kernel involved in any dump step,
>> meaning that you need either to start the process with some IPC, or it
>> just done in userland (with ptrace or other way to stop the process
>> plus reading /proc/mem)?
> 
> It is done in userland. CRIU uses ptrace, proc and even injects a small
> binary code in a target process to collect all required information to
> be able to restore the process in the same state later.
> 
>>
>> And on restore, how is this accomplished? 
> 
> The process is a bit more complicated, but for a basic understanding, it
> involves the following steps: fork a new process; restore all mappings;
> unmap all CRIU mappings; remap the restored mappings to the correct
> addresses; and finally, resume the process.
> 
> Thanks,
> Andrei

