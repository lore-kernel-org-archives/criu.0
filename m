Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC16C2E92D4
	for <criu@lists.linux.dev>; Mon, 17 Nov 2025 04:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=217.140.110.172
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1763354258; cv=none; b=AIRyrr9FtBhBegAo3dITclVY+rTdMIoDClHL3jAd94d47zOhnGxqik6V7y94dP9yRcNRf3NIwlwkrL6WliSR66S+F1+8oN1SYRKU72Z7xcGKC+vRCaSzCoPNjw1E5qYsjv63xRsR1VzF61Vv/VM9Ofv1MUQtwLNGuzWRDuQYMZY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1763354258; c=relaxed/simple;
	bh=WjdWD2gGQv7TecmStDHEdeEhFps+35kuu/7vGYgqnC0=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=WleNqyjiYb55bCNBVuyY1kZ1X4+9dCp8w1vqtArKtxZsbJ+6dgmoDrZdjGnJRpmQR9UBp2fkM6hpav51hezjWVXjU00EXMlSi0CEAV/qOtJti7dsbOxySKoAfUi1X6yXbkSKZN3mcDXPUy9C1ePZPSgiuMqyEE2VB5oC6Kv1bxU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com; spf=pass smtp.mailfrom=arm.com; arc=none smtp.client-ip=217.140.110.172
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7382FFEC;
	Sun, 16 Nov 2025 20:37:21 -0800 (PST)
Received: from [10.164.18.52] (unknown [10.164.18.52])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5314C3F63F;
	Sun, 16 Nov 2025 20:37:25 -0800 (PST)
Message-ID: <e89eba01-c76c-4ecd-8930-c188d89f4906@arm.com>
Date: Mon, 17 Nov 2025 10:07:22 +0530
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] make VM_SOFTDIRTY a sticky VMA flag
To: Andrei Vagin <avagin@gmail.com>,
 Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <Liam.Howlett@oracle.com>,
 Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, criu@lists.linux.dev
References: <cover.1763142412.git.lorenzo.stoakes@oracle.com>
 <CANaxB-yqsphFXvY0diEaHL+Bg4eJ+z_mqezxen9xVyoyL+4NMw@mail.gmail.com>
Content-Language: en-US
From: Anshuman Khandual <anshuman.khandual@arm.com>
In-Reply-To: <CANaxB-yqsphFXvY0diEaHL+Bg4eJ+z_mqezxen9xVyoyL+4NMw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/11/25 6:23 AM, Andrei Vagin wrote:
> On Fri, Nov 14, 2025 at 9:59 AM Lorenzo Stoakes
> <lorenzo.stoakes@oracle.com> wrote:
>>
>> Currently we set VM_SOFTDIRTY when a new mapping is set up (whether by
>> establishing a new VMA, or via merge) as implemented in __mmap_complete()
>> and do_brk_flags().
>>
>> However, when performing a merge of existing mappings such as when
>> performing mprotect(), we may lose the VM_SOFTDIRTY flag.
> 
> Losing VM_SOFTDIRTY is definitely a bug, thank you for fixing it.
> 
> A separate concern is whether merging two VMAs should be permitted when
> one has the VM_SOFTDIRTY flag set and another does not. I think the
> merging operation should be disallowed.The  issue is that

If merging VM_SOFTDIRTY and non-VM_SOFTDIRTY VMAs would not be allowed then
what is the point for moving VM_SOFTDIRTY as VM_STICKY ?
> PAGE_IS_SOFT_DIRTY will be reported for every page in the resulting VMA.
> Consider a scenario where a large VMA has only a small number of pages
> marked SOFT_DIRTY. If we merge it with a smaller VMA that does have
> VM_SOFTDIRTY, all pages in the originally large VMA will subsequently be
> reported as SOFT_DIRTY. As a result, CRIU will needlessly dump all of
> these pages again, even though the vast majority of them were unchanged
> since the prior checkpoint iteration.
> 
> Thanks,
> Andrei
> 
>>
>>
>> Lorenzo Stoakes (2):
>>   mm: propagate VM_SOFTDIRTY on merge
>>   testing/selftests/mm: add soft-dirty merge self-test
>>
>>  include/linux/mm.h                      | 23 ++++++-----
>>  tools/testing/selftests/mm/soft-dirty.c | 51 ++++++++++++++++++++++++-
>>  tools/testing/vma/vma_internal.h        | 23 ++++++-----
>>  3 files changed, 72 insertions(+), 25 deletions(-)
>>
>> --
>> 2.51.0
>>
> 

